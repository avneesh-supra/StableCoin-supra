// Copyright 2024 Circle Internet Group, Inc. All rights reserved.
//
// SPDX-License-Identifier: Apache-2.0
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

#[test_only]
module stablecoin::stablecoin_utils_tests {
    use supra_framework::object;

    use aptos_extensions::test_utils::assert_eq;
    use stablecoin::stablecoin_utils;

    const EXPECTED_STABLECOIN_OBJ_SEED: vector<u8> = b"stablecoin";

    #[test]
    fun stablecoin_obj_seed__should_return_expected_seed_value() {
        assert_eq(stablecoin_utils::stablecoin_obj_seed(), EXPECTED_STABLECOIN_OBJ_SEED);
    }

    #[test]
    fun stablecoin_address__should_return_expected_stablecoin_object_address() {
        // first verify that the configured stablecoin package address is the expected value (configured in the move.toml file)
        assert_eq(@deployer, @0x83967e1c3a0fe99ccc117e97df20ab7ab8e692a43292bb2f665774bd1cbac8e4);

        // then compare the expected stablecoin object address with a pre-computed value.
        let expected_address = object::create_object_address(&@stablecoin, EXPECTED_STABLECOIN_OBJ_SEED);
        assert_eq(expected_address, @0xfbfbe29493134618962ac32740cdca8f0d63d23e59b852f2785b44acddef49b3,);

        // lastly, compare the expected stablecoin object address with the stablecoin_address function return value.
        assert_eq(stablecoin_utils::stablecoin_address(), expected_address);
    }
}
