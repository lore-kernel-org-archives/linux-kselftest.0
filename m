Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603194;
	b=3gkcj5vTLingTvCmuZTSjO/BQ0PwvFh/awWH8+n1icMiEpQplzIlHhmTFaGRlVyddXVS
	 fob6G6UsT9Lgk31yOG/uCBIj4t+8sLSm2n+8uRwAoHIDkAX+ZIKGHEDe5iszW+qlmNNYl
	 AccnR2XFWbaw6nAJE2UKJ2WfMto0kmZBjiwHTMTWzKAyVGaBtXpIm+/0G6x3dWtXj0eyB
	 ruwRHHzQP+yUCn02FHqv1Bg/9Qq+S8Dy3t6OLA9M8MGlR1Z/a44CLlDlB4vbRhzx/06no
	 vj5Vzb4VwQljFW1wgiAaTiNyT9D/Z9nE4+2kX520/SIFtNJEApFenNojdG4+bKiUudQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603194;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ATG6YwRz7CU/W6zO3u6mU2PA5sNXZdGMKdg9LTLFPtE=;
	b=Wkl2MsXezmEt/PlgMJ5djTOucC0QVVjM8zQwSFn3jScVVgXq907kOVbyAy36atOW2E4d
	 jBUZKOpIn6zXf82EmHo746jGtTTytn+H4Kxcp/V2Ilzhfzl7b+TsCBQ8W1AGK7GP4PqdY
	 ZMPcgcvbQA6wRuY3SmWg0N2EbbrPxVEEY1EfEQ38Xfv/GqLGUKWG7V8PZLr026x80JFSl
	 jV3dX4uFMwPo+bzsDspWPraIplPvwh0MCfA4iLZYNaDs1I9GryMx5pQY173hdtNKWTFPq
	 eE7FR8DyEAPXjKFNbS00iOVhdsxk4wsVd1Rf1Bv6Pnv2jnK2hcmBcjUHzknxTNfnBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=V1AEfbuH;
	arc=none smtp.remote-ip=195.121.94.170
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BA4606A682
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BA4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=V1AEfbuH
X-KPN-MessageId: 2371c034-faed-11f1-9673-005056ab378f
Received: from smtp.kpnmail.nl (unknown [10.31.155.37])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 2371c034-faed-11f1-9673-005056ab378f;
	Fri, 18 Dec 2026 15:13:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=to:message-id:content-type:mime-version:subject:date:from;
	bh=ATG6YwRz7CU/W6zO3u6mU2PA5sNXZdGMKdg9LTLFPtE=;
	b=V1AEfbuHArDU5pm17FrwNJ2hBel0PJHodDjrwhEONLpYojjPYcvy7NmN5DBMB+gMBRYUVj0NKC9x9
	 9kLWrjaBmlneXX6SXZ6u5OJhSqjW0lmEK8/plDlYtTxf89rOaAzjmwkIJcwtynKy4ogvvhnBgi7ua+
	 B2fTyezUDnrScGlWIi/dWHn8sZ1c4Bwqj4dIZpiDDe+KI+QBJ8awCItiT0WwqhX0CA4NCt79pQXpfb
	 37mURR5ctOPC+1jmvYjwFdi9tIqangO2u1IxDNRjcAEf9xXy8CC7M92qnJOEv/a9o/QEhUukM5W9x2
	 JaXKBIhWFF3Zw4dJUYIuWBLRscOgspw==
X-KPN-MID: 33|FMwsMsGIWh2VjgY5nq7mA+OB2rdSZoLcW6Jm5XQ4DBfPAd9wy++m+enW8xlsiO4
 XAMGB7GcAMGyuU8f5EhAUQhLRmQSzXOrOCOVzrLqPI5s=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|ywYE+B5ik2qZZz8wQzVmnpK23TfCAmDjato/ur3mAzMmlF5sunIKsFqE9rRyIEI
 aYH1bWXrM1XngEb0XhUhXBw==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 234a49f8-faed-11f1-af15-005056ab1411;
	Fri, 18 Dec 2026 15:13:03 +0100 (CET)
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
Date: Fri, 18 Dec 2026 15:12:28 +0100
Subject: [PATCH v3 2/3] selftests: add option to print the time spent per
 test
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-kselftest-run-timer-v3-2-f3d43a5087c9@xs4all.nl>
References: <20261218-kselftest-run-timer-v3-0-f3d43a5087c9@xs4all.nl>
In-Reply-To: <20261218-kselftest-run-timer-v3-0-f3d43a5087c9@xs4all.nl>
To: Shuah Khan <shuah@kernel.org>, David Ahern <dsahern@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, 
 Hangbin Liu <hangbin.liu@linux.dev>, 
 =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re?= <ricardo@marliere.net>
Cc: linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.17-dev

There is currently no way to see how long each test took when running
kselftests through run_kselftest.sh. This information is useful for
CI/CD systems.

Add a -T/--timed option to run_kselftest.sh. When it is set, run_one()
prints a KTAP diagnostic line with the elapsed wall-clock time just
before the result line of each test that is actually run, e.g.:

  # selftests: timers: nanosleep
  # time: 12.34s
  ok 3 selftests: timers: nanosleep

Tested-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
Signed-off-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
---
 tools/testing/selftests/kselftest/runner.sh | 20 ++++++++++++++++++++
 tools/testing/selftests/run_kselftest.sh    |  8 ++++++++
 2 files changed, 28 insertions(+)

diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
index bbb2e61f323c..e4d05c7bfcd4 100644
--- a/tools/testing/selftests/kselftest/runner.sh
+++ b/tools/testing/selftests/kselftest/runner.sh
@@ -16,6 +16,7 @@ export timeout_rc=124
 export logfile=/dev/stdout
 export per_test_logging=
 export per_test_log_dir=/tmp
+export per_test_timing=
 export RUN_IN_NETNS=
 
 # Defaults for "settings" file fields:
@@ -56,6 +57,16 @@ tap_timeout()
 	fi
 }
 
+# Print the system uptime in hundredths of a second.
+uptime_cs()
+{
+	local up idle
+
+	read up idle < /proc/uptime
+	# Prefix the fraction with 1 so that a leading 0 isn't parsed as octal.
+	echo $((${up%.*} * 100 + 1${up#*.} - 100))
+}
+
 run_one()
 {
 	DIR="$1"
@@ -140,10 +151,18 @@ run_one()
 			fi
 		fi
 		cd `dirname $TEST` > /dev/null
+		if [ -n "$per_test_timing" ]; then
+			start=$(uptime_cs)
+		fi
 		(((( tap_timeout "$cmd" 2>&1; echo $? >&3) |
 			tap_prefix >&4) 3>&1) |
 			(read xs; exit $xs)) 4>>"$logfile"
 		rc=$?
+		if [ -n "$per_test_timing" ]; then
+			elapsed=$(($(uptime_cs) - start))
+			ktap_print_msg "$(printf 'time: %d.%02ds' \
+				$((elapsed / 100)) $((elapsed % 100)))"
+		fi
 		case "$rc" in
 		"$KSFT_PASS")
 			ktap_test_pass "$TEST_HDR_MSG";;
@@ -170,6 +189,7 @@ in_netns()
 		source $BASE_DIR/kselftest/runner.sh
 		logfile=$logfile
 		kselftest_override_timeout=$kselftest_override_timeout
+		per_test_timing=$per_test_timing
 		run_one $DIR $TEST
 	EOF
 }
diff --git a/tools/testing/selftests/run_kselftest.sh b/tools/testing/selftests/run_kselftest.sh
index e11b0e93ba41..0f2a8c619a9c 100755
--- a/tools/testing/selftests/run_kselftest.sh
+++ b/tools/testing/selftests/run_kselftest.sh
@@ -32,6 +32,7 @@ Usage: $0 [OPTIONS]
   -n | --netns			Run each test in namespace
   -h | --help			Show this usage info
   -o | --override-timeout	Number of seconds after which we timeout
+  -T | --timed			Print the time spent on each test
 EOF
 	exit $1
 }
@@ -101,6 +102,13 @@ while true; do
 		-o | --override-timeout)
 			kselftest_override_timeout="$2"
 			shift 2 ;;
+		-T | --timed)
+			if [ ! -r /proc/uptime ]; then
+				echo "Timing tests requires /proc/uptime" >&2
+				exit 1
+			fi
+			per_test_timing=1
+			shift ;;
 		-h | --help)
 			usage 0 ;;
 		"")

-- 
2.56.1

