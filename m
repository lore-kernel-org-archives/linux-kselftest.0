Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183995;
	b=2wOwSqtGWuDD7BPYV7/Fat7IeKQdLr2nz83n4FwutynbRyyshHqyB9feAWz1qh61rBpG
	 i0Da07okymFcYIoZwkrMoJRWHdMoBa2Qa1qHnc5v/P44oZlevdqlI0oPSBFSAcxBR6UIz
	 UGKxCRy4qbjAOBtSONyemfPKbuKgsTjDU/QPBt+e8iLUZ94ulx/FR8pwNWnuvasalaqDH
	 gneWXCuMO29KWRwrApQKWL7RblmN3dlbWwwJeEQBz0Pbqj61EgQuTlbN0nfEYCd/3a9Oo
	 gIEbzcRgghzWV19Kq0UQ+ikyLB508xcDmlsW+e13B2IwkoB6GjGaf59JwmcOk+andSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7oLnzRtRPIgcw/SPPla/VUgQalp53fBL5ra6tYP6rZ0=;
	b=4imFcw1dcQnhc+21Ucl23yX5NVutUsz0sCOpXXE721QxPbVx3YCHKuVneIm1ve4oM2hw
	 dLQ39pdRy8gGmhRFQTpiS20yFlZNBPBzslKPs+47PkFDLK39s5pQ6OZzdnvFDeGTQEgXQ
	 D3QSS/UDRuebVvAt39J/XXcDAHLxf387a7/UefDVbm5i8HGWQ1O2GTggG1rDCiJChdSkR
	 plHaCDqGixMQ0x32F3nyknMUvTrc7ObIH0X9r1uoXZLzPQpk5O3+M+2kd9UvIalTrDg7E
	 dIf37QKt0tELiG2GscFM+JxRRxxuBtnTCLYTViOoLNB9je7j/R84y+68+xVWqCyufBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kdegt4eq;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26E3606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 07:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D26E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kdegt4eq
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so1574472a91.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 23:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183994; x=1798788794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oLnzRtRPIgcw/SPPla/VUgQalp53fBL5ra6tYP6rZ0=;
        b=Kdegt4eqvd/zn9P41AyF4WbiSjowD8Cw207NRN54FvjCdCce955CnJP7c5WnfzibIl
         qtfIewlFFhMpihOW20HeDqRwfiQk4SFjg6/NQC5Mo78P0KMVJgoG/W0uBcv9nrA8gJMC
         csh+Hv8SpNJFFhdXLXzz7jZzd6gQ1BxrXlC7UUEissK+07OoHs2tVx9EwjAn6qSI0FIQ
         DPkLg3p/o+NWFNf+vnTMpyCi3hm/WR9pU9zkCpf0PcZCucAxoPxyvaks3mhONXLG+L0T
         /Tjy/ewmfJ8Y+HRNpQokNbO5P8QUj25jcp21/VD3Y7Pie/bCItlOBL+Z/TX//88kS/iz
         2ypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183994; x=1798788794;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7oLnzRtRPIgcw/SPPla/VUgQalp53fBL5ra6tYP6rZ0=;
        b=BphU8QzB5mQ4KO3UxizN0Pm+/HxFmCpsfWaIgwt/1PATQUqPu17nrXZ4U13D4pbJ8h
         oAwvAp47lFSkATPwJzS3hJ09qIBCMJVGaGL39uN2MeBeU4D7qMlOGsNA+q1ic7CD4MtR
         WUYhsl2z496uoqRQoIoGce6pVmkybMJUv2Zn1X4gxMWHk4OB5X5QjanxihGzllqE1Qgb
         /6tDu44ZjIfljQujbeFw9czOg9cG+YwZ55R9wzgcUCjxttGNnYgCdV39qnG0OtGJgQpq
         1b5rrHvk8pUq+4FZat/FEdohqXVundrrI8+ZCQHbTYn8f60CDJ4oLkOlPFiWCyRRDv+d
         VaXg==
X-Gm-Message-State: AB4q+uG+ZeUYhKIVBQ2yWQf0EYPrtSl9kVkcyeHYaWmV16WAumu7sShB
	JsG4IxLVnGfS+zfDDc5tqq9Qy5Zc1HDPQKAyJ8dVJDYI7PxywAw/iWnW
X-Gm-Gg: AZFdTZeeuq4uPaxeDX/KKcPZeZ1118ac5GBTQQcBKjvqF5d+vB0EQFJeuBPPUgjA+Du
	o2bobIP5A978KbiquLrPKjv4MKE1oZUEE6dyJ3z0Sq5P6Sps51mHAsm5o5UitOYFwHmnaCir4Y4
	Wah89n/LyAk7EZ9azflW/zvTFkS3Eb1T3245uVPMyePNzAjwxDsUSQuLv08m7+UGMAcKUTW7YSW
	eyDA5ix315rL2CEANWRq/BSmBBgp10m41R1ygO0Eqck/wRCM1u0VUfZ2GFFvR2lbmtJpGntDz76
	62KJcuemScLXUV0NATOF1S5b0TT94UwwSEHVESqNPmKrHsuH6NrD8+f9KlNZ34/yFsFOUCgDezb
	5zMsuglCzKTDWu4/9RZrKRsMp+4vgqLa0yaAt3FY0+bulKIEsenxh3tJhx5U8k3D1x/OO4CaQlA
	YytwsauJwVGRlGpsUViViCXWzAmCHUaEVj97dk4Br0qva3UEoRaHcUBW0ozQWT0Jo0fMErcitea
	n9eqfoLQZFlRBwLkMPxRhDnh4MI5oVOgRfQ46Vwgmn8rGCNKZ2P5eU/+bcBVRIveIJTMpPELaH8
	TA7Bv+IBV6FlKYDdAREd7DbO0avZBlXzfyqKho22KeK1jIOubYRjFCggaYLS8H7lkb5F+43NNAb
	zsrsxaEQ8s/oCnY25ACoLO5QHu/tf9G0O6xmse9TxeNMsl/DFBRUYVnQmjeyF9JcL7h2Y9wzqPy
	eMQsN8IMeOAaRT5u6GhbOf/P8D0Qyqe4z+eoLEoZqqMKIVhjw+8aF1tXPuTTiUbaf7
X-Received: by 2002:a17:90b:3f8d:b0:3bb:fd77:b9ed with SMTP id 98e67ed59e1d1-3bbfd77bd97mr5154708a91.0.1798183994040;
        Thu, 24 Dec 2026 23:33:14 -0800 (PST)
Received: from DESKTOP-4GB49L2 ([124.70.231.58])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm15504645a91.4.2026.12.24.23.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:33:13 -0800 (PST)
From: Qipeng Ding <goodmandqp@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	fmancera@suse.de,
	kuniyu@google.com,
	hangbin.liu@linux.dev
Subject: [PATCH net-next] selftests: net: fib_tests: preserve failures within route count groups
Date: Fri, 25 Dec 2026 15:31:56 +0800
Message-ID: <20261225073156.968-1-goodmandqp@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

check_rt_num() resets RET to zero each time a count matches. Some
callers perform multiple checks before logging a single result. A
successful final check can therefore hide an earlier failure and
make the entire script exit successfully despite a failure message.

Commit 4841fb8f557d ("selftests: fib_tests: use per-test return value
in subtests") separated the global exit code ret from the per-test
status RET, but it still resets RET inside check_rt_num().

Initialize RET before each independently logged group of checks.
Do not reset it on a subsequent successful count, so that any earlier
failure within the same group is retained. Independent groups still
start with a clean per-test status.

The original comparison and logging helpers were run with synthetic
integer count fixtures covering all 38 match/mismatch combinations
of the eight groups. The fix corrects all 11 mistaken group verdicts.
An additional sequence with each of the 14 checks individually
failing, plus an all-pass sequence, improves the final status from
9/15 to 15/15 correct. The full networking selftests were not run.

Found during data-driven white-box reconciliation of structured
protocol data with open-source code using AI. ChatGPT assisted with
source review, the minimal fix, the changelog and the offline tests.

Fixes: d7dbda878920 ("selftests: fib_tests: add fib6 from ra to static test")
Fixes: fdd973148a11 ("selftests: net: add ipv6 RA route to ECMP merge test")
Fixes: 3e9e84e92c9c ("selftest: net: Add GC test for temporary routes with exceptions.")
Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
---
 tools/testing/selftests/net/fib_tests.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/fib_tests.sh b/tools/testing/selftests/net/fib_tests.sh
index 84d7b5c..c4239bb 100755
--- a/tools/testing/selftests/net/fib_tests.sh
+++ b/tools/testing/selftests/net/fib_tests.sh
@@ -772,6 +772,7 @@ reset_dummy_10()
 	$IP -6 address add 2001:10::1/64 dev dummy_10
 }
 
+# RET accumulates failures within a group. Callers reset it before each group.
 check_rt_num()
 {
     local expected=$1
@@ -780,8 +781,6 @@ check_rt_num()
     if [ $num -ne $expected ]; then
 	echo "FAIL: Expected $expected routes, got $num"
 	RET=1
-    else
-	RET=0
     fi
 }
 
@@ -827,6 +826,7 @@ fib6_gc_test()
 	done
 	sleep $GC_WAIT_TIME
 	$NS_EXEC sysctl -wq net.ipv6.route.flush=1
+	RET=0
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
 	log_test "$RET" 0 "ipv6 route garbage collection"
 
@@ -845,6 +845,7 @@ fib6_gc_test()
 	done
 	# Wait for GC
 	sleep $GC_WAIT_TIME
+	RET=0
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
 	log_test "$RET" 0 "ipv6 route garbage collection (with permanent routes)"
 
@@ -863,6 +864,7 @@ fib6_gc_test()
 	done
 	# Wait for GC
 	sleep $GC_WAIT_TIME
+	RET=0
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
 	log_test "$RET" 0 "ipv6 route garbage collection (replace with expires)"
 
@@ -883,6 +885,7 @@ fib6_gc_test()
 
 	# Wait for GC
 	sleep $GC_WAIT_TIME
+	RET=0
 	check_rt_num 5 $($IP -6 route list |grep -v expires|grep 2001:20::|wc -l)
 	log_test "$RET" 0 "ipv6 route garbage collection (replace with permanent)"
 
@@ -923,6 +926,7 @@ fib6_gc_test()
 		-r 2001:10::$i -t fe80:dead::3 -p ICMP6
 	done
 
+	RET=0
 	check_rt_num 5 $($IP -6 route list | grep expires | grep 2001:10:: | wc -l)
 
 	# Promote to permanent routes by "prepend" (w/o NLM_F_EXCL and NLM_F_REPLACE)
@@ -975,6 +979,7 @@ fib6_gc_test()
 
 	# Wait for GC
 	sleep $GC_WAIT_TIME
+	RET=0
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
 	log_test "$RET" 0 "ipv6 route garbage collection (RA message)"
 
@@ -1591,6 +1596,7 @@ fib6_ra_to_static()
 	$IP -6 address add 2001:12::dead/64 dev veth1 nodad
 
 	# On-link route won't expire anymore, default route still owned by RA
+	RET=0
 	check_rt_num 1 $($IP -6 route list |grep expires|wc -l)
 
 	# Send a second RA message with a prefix from veth2.
@@ -1616,6 +1622,7 @@ fib6_ra_to_static()
 	$NS_EXEC ra6 -i veth2 -d 2001:10::1 -R 2001:12::/64#1#120
 
 	# Routes are not merged as RA routes are not elegible for ECMP
+	RET=0
 	check_rt_num 2 "$($IP -6 route list | grep -c "2001:12::/64 via")"
 
 	$IP -6 route append 2001:12::/64 via fe80::dead:feeb dev veth1
-- 
2.55.0.windows.3

