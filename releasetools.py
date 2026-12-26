# Copyright (C) 2009 The Android Open Source Project
# Copyright (c) 2011, The Linux Foundation. All rights reserved.
# Copyright (C) 2017-2018 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

import common


def FullOTA_InstallEnd(info):
  OTA_InstallEnd(info, info.input_zip)


def IncrementalOTA_InstallEnd(info):
  OTA_InstallEnd(info, info.target_zip)


def OTA_InstallEnd(info, target_zip):
  info.script.Print("Updating verified boot metadata...")
  # Write the top-level image last, after both chained partitions.
  for partition in ("vbmeta_system", "vbmeta_vendor", "vbmeta"):
    filename = partition + ".img"
    data = target_zip.read("IMAGES/" + filename)
    if not data or len(data) > 8 * 1024 * 1024:
      raise ValueError("Invalid image size for " + filename)
    common.ZipWriteStr(info.output_zip, filename, data)
    info.script.AppendExtra(
        'assert(package_extract_file("%s", "/dev/block/by-name/%s"));' %
        (filename, partition))
