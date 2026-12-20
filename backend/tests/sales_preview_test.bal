// Copyright (c) 2026 WSO2 LLC. (https://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied.  See the License for the
// specific language governing permissions and limitations
// under the License.

import pitstop.authorization;

import ballerina/test;

// Who gets the sales preview privilege: only a member of the configured preview role. Another role, such as the admin role, never
// stands in for it, and a deployment that leaves the role unset gives it to no one.

@test:Config {}
function previewRoleMemberGetsPreview() {
    test:assertTrue(authorization:isPreviewRoleMember("preview-testers", ["everyone", "preview-testers"]));
}

@test:Config {}
function previewRoleIsMatchedExactly() {
    test:assertFalse(authorization:isPreviewRoleMember("preview-testers", ["Preview-Testers"]));
    test:assertFalse(authorization:isPreviewRoleMember("preview-testers", ["preview-tester"]));
}

@test:Config {}
function otherRolesDoNotGetPreview() {
    // An admin who is not in the preview role is not a member.
    test:assertFalse(authorization:isPreviewRoleMember("preview-testers", ["everyone", "sales-admins"]));
}

@test:Config {}
function noGroupsDoNotGetPreview() {
    test:assertFalse(authorization:isPreviewRoleMember("preview-testers", []));
}

function unsetPreviewRoles() returns map<[string]> => {
    "empty": [""],
    "blank": ["   "]
};

@test:Config {dataProvider: unsetPreviewRoles}
function unsetPreviewRoleMatchesNoOne(string previewRole) {
    test:assertFalse(authorization:isPreviewRoleMember(previewRole, ["everyone", ""]));
    test:assertFalse(authorization:isPreviewRoleMember(previewRole, []));
}
