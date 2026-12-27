Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370627;
	b=wV4zEngO0/bhTGg36vlFJMFFi5xQG82+gmdnocLdzP8BOE+Eerix/T9dyiMzLy5/9RsM
	 sCeGOgEDWtDizcjPGmlpBH2hqXCR7QgcKjmDicWoqYIQpZZCcudW+5He/lexSqXeUjNvN
	 rOXQiF8oNJx16OpMgs6PInfZ1bikm1AOL1+LDjV5WewgB3yX6pdU8H1rbNv1nrivwLiNO
	 26QWE3v8NSwDV09q0/3U5fzcTVHAn47HgFGUUG4H8sOgxXFTOj9tkRicV5iiORbkzdJqq
	 9dA6hirA/3YSkKU0SuMczSxXN+/+ebBIX9vseLhGurv7qJTcFq3beohcn9pD37+7A2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370627;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7T/GTU59q9uaLLjtM1MarIJlL1O1QSzJus9qbmvW8sk=;
	b=kfv7uMA0Mq2P6qQltMM0xBD3+5eSiQBJRtqm9g1AwdgzGah1GNsoPUGuk8JHCmBiQ4Ao
	 pA4yoJlQRi5CDtb8nl+7e8JMF4Ls8qiGOTlt8m+M/1M48e0L4vvGZhf6hXs4znj7NkxDy
	 EKORlNQm9tZrUT/62jFoSZHGyfy2mxE08xkv/yaR2Pivl6lDkRY0Z5NuMe3uyjiTjaDGf
	 ivDgjQb2CpNL0YF8GKRvM3dF06YuzN7Gui8mcvQ6HbQ7YtmM5tGW7/otDl1rOgl0Zx4DC
	 U94o+EUJiIJWOQd1grftjtGgKWLQo8NKVW2TrB5/r/a7uu5PQnrA4cr3X1dL6Pay19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ErCodtUv;
	arc=none smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC87B606A322
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 11:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC87B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ErCodtUv
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798370627; x=1829906627;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=s+VkqMV5fYxFP7Mhs1MjVl8r8cmF17vHju/froXklt8=;
  b=ErCodtUvfQsss3gaPpH4rDBlt0Dv5qefKrg+PAccpk/oe13sLx9nukWZ
   ruZ+iOEuxrbNBZ0T4xjx//aYUCaglGa7OG+ym5sfEkXzpP6wWYy5aoXCJ
   Ch4d+VQ0dQg2WOv5VqkXr4v8d5snewLmRa5BeVkqm6XMpg7dLm9Y3pcL6
   69mvn8lkgs7pK0j+h/J9oNWLnsOkZbLD1Lxms8n0HMrQfKBuMljeNUI27
   2fQg1RSWjfYtdBYbDG2T8kto9+8BdUs6CJymwC7z+fLp0IA7f28uzRfCb
   x9Cln2e8rI8vnJPSK0ZIl/keoMzV3qgGKE6dv0w9BtFFVwVKb3N5B6gSx
   A==;
X-CSE-ConnectionGUID: II0O697FQfC/rrnW5AEXgA==
X-CSE-MsgGUID: 1NmiWbzbQOyXLntRszZHfg==
X-IronPort-AV: E=Sophos;i="6.29,129,1794844800"; 
   d="scan'208";a="164331592"
Received: from uls-op-cesaip02.wdc.com (HELO uls-op-esad2-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 27 Dec 2026 19:23:41 +0800
X-CSE-ConnectionGUID: 6X009LvwRcON1jBtcB6Wbg==
X-CSE-MsgGUID: KczMMGLBSWOmiqTVnyfnmg==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad2-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 27 Dec 2026 03:23:41 -0800
X-CSE-ConnectionGUID: nNfKXRRCT1iWsx+klxSQnQ==
X-CSE-MsgGUID: kGZs39tOTEaPOnVT84Y5Fg==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 27 Dec 2026 03:23:40 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-block@vger.kernel.org
Cc: Ted Ts'o <tytso@mit.edu>,
	dennis.maisenbacher@wdc.com,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH blktests v2 2/2] check: add summary statistics to JSON report and --stats option
Date: Sun, 27 Dec 2026 20:23:37 +0900
Message-ID: <20261227112337.36849-3-shinichiro.kawasaki@wdc.com>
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

Add summary statistics (total, passed, failed, not run, time_in_seconds) to
JSON output. The JSON now includes a "summary" object with aggregate
statistics, with time_in_seconds written as a number.

Add --stats (-s) option to print summary statistics to stdout whenever it is
given, including together with --json. This provides a quick way to see test
results summary with or without generating a full JSON file.

Add STATS_FILE for storing summary statistics and helper functions such
as _write_stats, _increment_stat, and _add_runtime etc, to access the
stats file.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 Documentation/running-tests.md |  13 +++-
 check                          | 132 ++++++++++++++++++++++++++++++++-
 2 files changed, 141 insertions(+), 4 deletions(-)

diff --git a/Documentation/running-tests.md b/Documentation/running-tests.md
index a11c878..9a6304b 100644
--- a/Documentation/running-tests.md
+++ b/Documentation/running-tests.md
@@ -139,7 +139,9 @@ DEVICE_ONLY=1
 ### JSON Report
 
 Use `-j FILE` or `--json=FILE` to write test results in JSON format. The output
-file can also be specified with the `JSON_OUTPUT` configuration variable.
+file can also be specified with the `JSON_OUTPUT` configuration variable. Use
+`-s` or `--stats` to print summary statistics to stdout, or set the `STATS`
+configuration variable.
 
 ```json
 {
@@ -160,7 +162,14 @@ file can also be specified with the `JSON_OUTPUT` configuration variable.
         "unsupported transport"
       ]
     }
-  ]
+  ],
+  "summary": {
+    "total": 2,
+    "passed": 1,
+    "failed": 0,
+    "not run": 1,
+    "time_in_seconds": 0.123
+  }
 }
 ```
 
diff --git a/check b/check
index 67077a4..78b1742 100755
--- a/check
+++ b/check
@@ -583,6 +583,7 @@ _call_test() {
 	_write_test_run
 	_output_test_run
 	_write_json_test_run
+	_update_stat "${TEST_RUN["status"]}" "${TEST_RUN["runtime"]}"
 
 	if [[ ${TEST_RUN["status"]} = fail ]]; then
 		case "${TEST_RUN["reason"]}" in
@@ -828,6 +829,7 @@ _check_and_call_test_device() {
 				_unload_modules
 				_write_json_entry "$TEST_NAME" "not run" \
 					"$DESCRIPTION" "" "" "" ""
+				_update_stat "not run"
 				return 0
 			fi
 
@@ -1029,6 +1031,7 @@ _run_group() {
 			_output_notrun "${group}/***"
 			_write_json_entry "${group}/***" "not run" "" "" "" \
 				"" ""
+			_update_stat "not run"
 			return 0
 		fi
 	fi
@@ -1045,6 +1048,7 @@ _run_group() {
 				_output_notrun "${group}/*** => $(basename "$TEST_DEV")"
 				_write_json_entry "${group}/***" "not run" "" "" \
 					"" "" "$(basename "$TEST_DEV")"
+				_update_stat "not run"
 				unset "TEST_DEVS[$i]"
 				unset SKIP_REASONS
 			fi
@@ -1070,6 +1074,7 @@ _run_group() {
 					_output_notrun "${group}/*** => $(basename "$TEST_DEV")"
 					_write_json_entry "${group}/***" "not run" "" \
 						"" "" "" "$(basename "$TEST_DEV")"
+					_update_stat "not run"
 					unset "devs[$i]"
 					unset "sysfs_dirs[$i]"
 					unset SKIP_REASONS
@@ -1136,6 +1141,100 @@ declare JSON_OUTPUT_FILE
 declare JSON_OUTPUT_TEMP
 # plain text file with single number for JSON array comma placement
 declare COUNTER_FILE
+# plain text file with 5 numbers (total, passed, failed, not_run, time)
+declare STATS_FILE
+
+_init_stats() {
+	[[ -z $STATS && -z $JSON_OUTPUT ]] && return
+
+	STATS_FILE=$(mktemp --tmpdir blktests_stats_XXXXXX)
+	# Initialize summary statistics to 0
+	_write_stats 0 0 0 0 0
+}
+
+_finalize_stats() {
+	[[ -z $STATS_FILE ]] && return
+
+	local -a stats
+	if [[ -n $STATS ]]; then
+		mapfile -t stats < "$STATS_FILE"
+
+		echo "total: ${stats[0]}"
+		echo "passed: ${stats[1]}"
+		echo "failed: ${stats[2]}"
+		echo "not run: ${stats[3]}"
+		echo "time: ${stats[4]}s"
+	fi
+
+	rm -f "$STATS_FILE"
+}
+
+# write 5 numbers (total, passed, failed, not_run, time)
+_write_stats() {
+	local e
+
+	for e in "${@}"; do
+		echo "${e/ /}"
+	done > "$STATS_FILE"
+}
+
+_increment_stat() {
+	local field=$1
+	local -a stats
+	mapfile -t stats < "$STATS_FILE"
+
+	case "$field" in
+	total)
+		((stats[0]++))
+		;;
+	passed)
+		((stats[1]++))
+		;;
+	failed)
+		((stats[2]++))
+		;;
+	notrun)
+		((stats[3]++))
+		;;
+	esac
+
+	_write_stats "${stats[@]}"
+}
+
+_add_runtime() {
+	local runtime=$1
+	local -a stats
+
+	mapfile -t stats < "$STATS_FILE"
+	stats[4]=$(awk "BEGIN {printf \"%.3f\", ${stats[4]} + ${runtime%s}}")
+	_write_stats "${stats[@]}"
+}
+
+# Update summary statistics in file if stats tracking is enabled
+_update_stat() {
+	local status=$1
+	local runtime=${2:-}
+
+	[[ -z $STATS_FILE ]] && return
+
+	_increment_stat total
+	case $status in
+	"pass")
+		_increment_stat passed
+		;;
+	"fail")
+		_increment_stat failed
+		;;
+	"not run")
+		_increment_stat notrun
+		;;
+	esac
+
+	# Add runtime to total
+	if [[ -n $runtime ]]; then
+		_add_runtime "$runtime"
+	fi
+}
 
 _init_json_output() {
 	[[ -z $JSON_OUTPUT ]] && return
@@ -1158,7 +1257,28 @@ _finalize_json_output() {
 	[[ -z $JSON_OUTPUT ]] && return
 
 	# Close the results array
-	echo '  ]' >> "$JSON_OUTPUT_TEMP"
+	echo '  ],' >> "$JSON_OUTPUT_TEMP"
+
+	# Read summary statistics from file
+	local -a stats
+	mapfile -t stats < "$STATS_FILE"
+	local json_total="${stats[0]}"
+	local json_passed="${stats[1]}"
+	local json_failed="${stats[2]}"
+	local json_notrun="${stats[3]}"
+	local json_total_time="${stats[4]}"
+
+	# Write summary object
+	local summary="  \"summary\": {
+    \"total\": $json_total,
+    \"passed\": $json_passed,
+    \"failed\": $json_failed,
+    \"not run\": $json_notrun,
+    \"time_in_seconds\": ${json_total_time}
+  }"
+
+	echo "$summary" >> "$JSON_OUTPUT_TEMP"
+
 	# Close the JSON object
 	echo '}' >> "$JSON_OUTPUT_TEMP"
 
@@ -1277,6 +1397,7 @@ _check() {
 	SRCDIR="$(realpath src)"
 
 	_init_json_output
+	_init_stats
 
 	local test_dev test_name
 	local -a all_test_devs_in_array
@@ -1343,6 +1464,7 @@ _check() {
 	fi
 
 	_finalize_json_output
+	_finalize_stats
 
 	return $ret
 }
@@ -1400,6 +1522,7 @@ Test runs:
 			 followed by ':' and conditions, e.g.
 			 nvme/004:tr=rdma
   -j, --json=FILE	 write test results in JSON format to the given file
+  -s, --stats		 print summary statistics to stdout
 
 Miscellaneous:
   -c, --config=FILE	 load configuration from FILE instead of the default
@@ -1422,7 +1545,7 @@ Miscellaneous:
 
 _check_dependencies
 
-if ! TEMP=$(getopt -o 'do:q::x:i:c:j:th' --long 'device-only,quick::,exclude:,ignore-failure:,output:,config:,json:,cmd-trace,help' -n "$0" -- "$@"); then
+if ! TEMP=$(getopt -o 'do:q::x:i:c:j:sth' --long 'device-only,quick::,exclude:,ignore-failure:,output:,config:,json:,stats,cmd-trace,help' -n "$0" -- "$@"); then
 	exit 1
 fi
 
@@ -1462,6 +1585,10 @@ while true; do
 			OPTION_JSON="$2"
 			shift 2
 			;;
+		'-s'|'--stats')
+			OPTION_STATS=1
+			shift
+			;;
 		'-c'|'--config')
 			# shellcheck source=/dev/null
 			. "$2"
@@ -1499,6 +1626,7 @@ DEVICE_ONLY="${OPTION_DEVICE_ONLY:-${DEVICE_ONLY:-0}}"
 OUTPUT="${OPTION_OUTPUT:-${OUTPUT:-results}}"
 
 JSON_OUTPUT="${OPTION_JSON:-${JSON_OUTPUT:-}}"
+STATS="${OPTION_STATS:-${STATS:-}}"
 
 QUICK_RUN="${OPTION_QUICK_RUN:-${QUICK_RUN:-0}}"
 if [[ -n $OPTION_QUICK_RUN && $OPTION_QUICK_RUN -ne 0 ]]; then
-- 
2.56.0

