Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370626;
	b=5VRq0dqgAW9pa1Wo+dQYENNoE6v6ax9mmIAAgnNga7mo+5w4jNUzQLcM6HGUm29YAvkj
	 RzGQ/CVGszXB0C+KjyM96DjsF3ukKlxVxoBD76UsRnrvXA4wftNknUOsF3fWxY1PjdUBp
	 QN3uVRPqcSBIYxel+/2kHkdbQ+cabVaSRkzlY+Q4LEmcnHzc9BP1KdtmRq+ri4CjYd8Fg
	 CaqwTPIZBx5NshxwxDdA0K4GFWG2F5pY3VpC9RDEMuYUHcoz/MpNc3YXq/BnaHWkgbsRu
	 NFVTkseGMpteTHrbNDEzBBl26n8v//GUjvoT55Vshnz+g02/Zhf6Kc8xWANMk0e5GRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370626;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SbyQUWffJTnMV6TVOzglmjW965dYPQTsYu6OovhiY8I=;
	b=z3YR7MAsemWKyalnRUYRqaUeAOH5I9FEhzvkuLZeuCalGeVI/pn+4t+oxNCF2Di3/rgq
	 i4C/zt1Cgr6BKLJiXGrriasHF1BiYSd4S//U9+mfWlTzjE/eZ0LtuZ3Sm263CArXUJ0bx
	 IeGpGNHwD7wolWkK1p+THFYmpEdb9QFkjGqbimVV44XvI25y+mV3Ji807WUrlrWK51zAb
	 MSSIk0ak7SFbXACqCLrrhG+yhHFPxP/yhIaRLLZ5HP4t5/WYqgZQLlSFgMR7NuzqklQYq
	 IlTNedOBitUg4tM17Kn0oY68B8K4urGRF0aEb7b/K2W8g6QKvt7lmxCVrvCsZBd7PiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="FUUZ99/y";
	arc=none smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736F3606A320
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 11:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=FUUZ99/y
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798370627; x=1829906627;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zQWG42zOuJaXcmVoZXhR+Ug3+UDIYqqRrf3KPYI5izE=;
  b=FUUZ99/yo3AX77o4eF/DGCs1JO7ukrvdDfO2dc0BawtYs5EfASvRdqt7
   BMdh1NM+EkGKhEue6+8T3ZN3dltsvDmwyBbKcWf5QK71vwUdXqnx+M++W
   w3AQp0fnlmUU9jnDGMd/YFKpzv3fKRX9AIbcKHkZuC6qDIL3L8al6pDSA
   dvwS36o8eHxV0aWihaFYaqKSbww/au+XqnrWrT7IOz0YkPMlvmg9DDjhQ
   wK9szgNQ0Jtnsf5A9JY7UreyG5BwXvZ95EZrYrpQcl3O0Yb0h9xm21IXy
   V//SkfIgM1c+ivk23+ZXKpas4lUY0lY0vZuBdvYbq/0khYOp2M8heHl0k
   A==;
X-CSE-ConnectionGUID: yY6BMHqeSpS+X2cMfugr0w==
X-CSE-MsgGUID: +vvlhwVlTmORozeH0+PCzw==
X-IronPort-AV: E=Sophos;i="6.29,129,1794844800"; 
   d="scan'208";a="164331588"
Received: from uls-op-cesaip02.wdc.com (HELO uls-op-esad2-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 27 Dec 2026 19:23:40 +0800
X-CSE-ConnectionGUID: 6BQylMXPS1yIROFA12QtyA==
X-CSE-MsgGUID: QTJzCxRNTOunOG9GjHEVgA==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad2-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 27 Dec 2026 03:23:39 -0800
X-CSE-ConnectionGUID: 0neoPTZWS6GZYYVxIk81vg==
X-CSE-MsgGUID: rEeqCh4vTwmXEEGL40iocg==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 27 Dec 2026 03:23:39 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-block@vger.kernel.org
Cc: Ted Ts'o <tytso@mit.edu>,
	dennis.maisenbacher@wdc.com,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH blktests v2 1/2] check: add JSON format output option for test results
Date: Sun, 27 Dec 2026 20:23:36 +0900
Message-ID: <20261227112337.36849-2-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261227112337.36849-1-shinichiro.kawasaki@wdc.com>
References: <20261227112337.36849-1-shinichiro.kawasaki@wdc.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add --json command-line option to write test results in JSON format to a
specified file. The JSON output uses the "results" array containing test
result objects with name, condition, status, description, numeric
runtime_in_seconds, and additional fields like exit_status or a skip_reasons
array depending on the test outcome.

To write result objects separated with commas, it is required to know
the number of the objects to properly handle the comma placement. For
that purpose, use a file-based counter since tests run in subshells and
environment variables don't share state across subshells. This counter
file and the temporary JSON output file are created using mktemp.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 Documentation/running-tests.md |  31 ++++++
 check                          | 186 ++++++++++++++++++++++++++++++++-
 2 files changed, 216 insertions(+), 1 deletion(-)

diff --git a/Documentation/running-tests.md b/Documentation/running-tests.md
index 179db49..a11c878 100644
--- a/Documentation/running-tests.md
+++ b/Documentation/running-tests.md
@@ -136,6 +136,37 @@ passing the `-d` command line option or setting the `DEVICE_ONLY` variable.
 DEVICE_ONLY=1
 ```
 
+### JSON Report
+
+Use `-j FILE` or `--json=FILE` to write test results in JSON format. The output
+file can also be specified with the `JSON_OUTPUT` configuration variable.
+
+```json
+{
+  "results": [
+    {
+      "name": "meta/001",
+      "status": "pass",
+      "description": "test description",
+      "runtime_in_seconds": 0.123
+    },
+    {
+      "name": "nvme/004",
+      "condition": "tr=loop",
+      "status": "not run",
+      "description": "test description",
+      "skip_reasons": [
+        "missing required command",
+        "unsupported transport"
+      ]
+    }
+  ]
+}
+```
+
+The `condition` field appears for tests run under conditions such as
+`tr=loop`, and `skip_reasons` is an array.
+
 ### Zoned Block Device
 
 To run test cases for zoned block devices, set the `RUN_ZONED_TESTS` variable.
diff --git a/check b/check
index 5dc8753..67077a4 100755
--- a/check
+++ b/check
@@ -302,6 +302,29 @@ _output_status() {
 	echo "]"
 }
 
+_write_json_test_run() {
+	local device
+
+	if [[ "${TEST_DEV:-}" ]]; then
+		device="$(basename "$TEST_DEV")"
+	elif [[ "${TEST_DEV_ARRAY:-}" ]]; then
+		local dev
+		local -a devs
+		for dev in "${TEST_DEV_ARRAY[@]}"; do
+			devs+=("${dev##*/}")
+		done
+		device="${devs[*]}"
+	fi
+
+	_write_json_entry "$TEST_NAME" \
+		"${TEST_RUN["status"]}" \
+		"${TEST_RUN["description"]}" \
+		"${TEST_RUN["runtime"]}" \
+		"${TEST_RUN["reason"]:-}" \
+		"${TEST_RUN["exit_status"]:-}" \
+		"$device"
+}
+
 _output_skip_reasons()
 {
 	for reason in "${SKIP_REASONS[@]}"; do
@@ -559,6 +582,7 @@ _call_test() {
 
 	_write_test_run
 	_output_test_run
+	_write_json_test_run
 
 	if [[ ${TEST_RUN["status"]} = fail ]]; then
 		case "${TEST_RUN["reason"]}" in
@@ -802,6 +826,8 @@ _check_and_call_test_device() {
 			if [[ -v SKIP_REASONS ]]; then
 				_output_notrun "$TEST_NAME"
 				_unload_modules
+				_write_json_entry "$TEST_NAME" "not run" \
+					"$DESCRIPTION" "" "" "" ""
 				return 0
 			fi
 
@@ -1001,6 +1027,8 @@ _run_group() {
 		group_requires
 		if [[ -v SKIP_REASONS ]]; then
 			_output_notrun "${group}/***"
+			_write_json_entry "${group}/***" "not run" "" "" "" \
+				"" ""
 			return 0
 		fi
 	fi
@@ -1015,6 +1043,8 @@ _run_group() {
 			group_device_requires
 			if [[ -v SKIP_REASONS ]]; then
 				_output_notrun "${group}/*** => $(basename "$TEST_DEV")"
+				_write_json_entry "${group}/***" "not run" "" "" \
+					"" "" "$(basename "$TEST_DEV")"
 				unset "TEST_DEVS[$i]"
 				unset SKIP_REASONS
 			fi
@@ -1038,6 +1068,8 @@ _run_group() {
 				group_device_requires
 				if [[ -v SKIP_REASONS ]]; then
 					_output_notrun "${group}/*** => $(basename "$TEST_DEV")"
+					_write_json_entry "${group}/***" "not run" "" \
+						"" "" "" "$(basename "$TEST_DEV")"
 					unset "devs[$i]"
 					unset "sysfs_dirs[$i]"
 					unset SKIP_REASONS
@@ -1099,10 +1131,153 @@ declare -a TEST_DEV_ARRAY
 declare -A TEST_DEV_ARRAY_SYSFS_DIRS
 declare -A TEST_CASE_DEV_ARRAY
 declare -A TEST_CASE_DEV_ARRAY_SYSFS_DIRS
+
+declare JSON_OUTPUT_FILE
+declare JSON_OUTPUT_TEMP
+# plain text file with single number for JSON array comma placement
+declare COUNTER_FILE
+
+_init_json_output() {
+	[[ -z $JSON_OUTPUT ]] && return
+
+	JSON_OUTPUT_FILE="$JSON_OUTPUT"
+	if ! : > "$JSON_OUTPUT_FILE"; then
+		_error "cannot write JSON output file $JSON_OUTPUT_FILE"
+	fi
+	JSON_OUTPUT_TEMP=$(mktemp --tmpdir blktests_json_XXXXXX)
+	COUNTER_FILE=$(mktemp --tmpdir blktests_counter_XXXXXX)
+
+	# Create/truncate the JSON file and write opening structure
+	echo '{' > "$JSON_OUTPUT_TEMP"
+	echo '  "results": [' >> "$JSON_OUTPUT_TEMP"
+
+	echo "0" > "$COUNTER_FILE"
+}
+
+_finalize_json_output() {
+	[[ -z $JSON_OUTPUT ]] && return
+
+	# Close the results array
+	echo '  ]' >> "$JSON_OUTPUT_TEMP"
+	# Close the JSON object
+	echo '}' >> "$JSON_OUTPUT_TEMP"
+
+	cp "$JSON_OUTPUT_TEMP" "$JSON_OUTPUT_FILE"
+	rm -f "$COUNTER_FILE" "$JSON_OUTPUT_TEMP"
+}
+
+_inc_counter() {
+	local counter
+
+	counter=$(<"$COUNTER_FILE")
+	((counter++))
+	echo "$counter" > "$COUNTER_FILE"
+	echo "$counter"
+}
+
+_add_json_entry() {
+	local counter=$1
+	local json_entry="$2"
+
+	# Add comma to previous entry if not the first entry
+	if ((counter > 1 )); then
+		# Add comma after the previous closing brace
+		sed -i '$ s/}/},/' "$JSON_OUTPUT_TEMP"
+	fi
+
+	echo "$json_entry" >> "$JSON_OUTPUT_TEMP"
+}
+
+_json_escape() {
+	local s="$1"
+	s=${s//\\/\\\\}
+	s=${s//\"/\\\"}
+	s=${s//$'\t'/\\t}
+	s=${s//$'\r'/\\r}
+	s=${s//$'\n'/\\n}
+	printf '%s' "$s"
+}
+
+_write_json_entry() {
+	local test_name="$1"
+	local status="$2"
+	local description="$3"
+	local runtime="$4"
+	local reason="$5"
+	local exit_status="$6"
+	local device="$7"
+	local counter
+	local json_entry
+	local separator
+	local skip_reason
+
+	[[ -z $JSON_OUTPUT ]] && return
+
+	counter=$(_inc_counter)
+
+	json_entry="    {
+      \"name\": \"$(_json_escape "$test_name")\""
+
+	if [[ -n ${COND_DESC:-} ]]; then
+		json_entry+=","
+		json_entry+="
+      \"condition\": \"$(_json_escape "$COND_DESC")\""
+	fi
+
+	json_entry+=",
+      \"status\": \"$(_json_escape "$status")\",
+      \"description\": \"$(_json_escape "$description")\""
+
+	if [[ -n $runtime ]]; then
+		json_entry+=","
+		json_entry+="
+      \"runtime_in_seconds\": ${runtime%s}"
+	fi
+
+	if [[ -n $reason ]]; then
+		json_entry+=","
+		json_entry+="
+      \"reason\": \"$(_json_escape "$reason")\""
+	fi
+
+	if [[ -n $exit_status ]]; then
+		json_entry+=","
+		json_entry+="
+      \"exit_status\": $exit_status"
+	fi
+
+	if [[ -n $device ]]; then
+		json_entry+=","
+		json_entry+="
+      \"device\": \"$(_json_escape "$device")\""
+	fi
+
+	if [[ $status == "not run" && -v SKIP_REASONS ]]; then
+		json_entry+=","
+		json_entry+="
+      \"skip_reasons\": ["
+		separator=
+		for skip_reason in "${SKIP_REASONS[@]}"; do
+			json_entry+="$separator
+        \"$(_json_escape "$skip_reason")\""
+			separator=,
+		done
+		json_entry+="
+      ]"
+	fi
+
+	json_entry+="
+    }"
+
+	_add_json_entry "$counter" "$json_entry"
+}
+
 _check() {
 	# shellcheck disable=SC2034
 	SRCDIR="$(realpath src)"
 
+	_init_json_output
+
 	local test_dev test_name
 	local -a all_test_devs_in_array
 	local km_log="${OUTPUT}/start.kmemleak"
@@ -1167,6 +1342,8 @@ _check() {
 		(($? != 0)) && ret=1
 	fi
 
+	_finalize_json_output
+
 	return $ret
 }
 
@@ -1222,6 +1399,7 @@ Test runs:
 			 failure affect the exit status; TEST may be
 			 followed by ':' and conditions, e.g.
 			 nvme/004:tr=rdma
+  -j, --json=FILE	 write test results in JSON format to the given file
 
 Miscellaneous:
   -c, --config=FILE	 load configuration from FILE instead of the default
@@ -1244,7 +1422,7 @@ Miscellaneous:
 
 _check_dependencies
 
-if ! TEMP=$(getopt -o 'do:q::x:i:c:th' --long 'device-only,quick::,exclude:,ignore-failure:,output:,config:,cmd-trace,help' -n "$0" -- "$@"); then
+if ! TEMP=$(getopt -o 'do:q::x:i:c:j:th' --long 'device-only,quick::,exclude:,ignore-failure:,output:,config:,json:,cmd-trace,help' -n "$0" -- "$@"); then
 	exit 1
 fi
 
@@ -1280,6 +1458,10 @@ while true; do
 			OPTION_IGNORE_FAILURE+=("$2")
 			shift 2
 			;;
+		'-j'|'--json')
+			OPTION_JSON="$2"
+			shift 2
+			;;
 		'-c'|'--config')
 			# shellcheck source=/dev/null
 			. "$2"
@@ -1316,6 +1498,8 @@ DEVICE_ONLY="${OPTION_DEVICE_ONLY:-${DEVICE_ONLY:-0}}"
 
 OUTPUT="${OPTION_OUTPUT:-${OUTPUT:-results}}"
 
+JSON_OUTPUT="${OPTION_JSON:-${JSON_OUTPUT:-}}"
+
 QUICK_RUN="${OPTION_QUICK_RUN:-${QUICK_RUN:-0}}"
 if [[ -n $OPTION_QUICK_RUN && $OPTION_QUICK_RUN -ne 0 ]]; then
 	TIMEOUT="${OPTION_TIMEOUT:-${TIMEOUT:-30}}"
-- 
2.56.0

