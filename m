Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626635;
	b=uBtC3P0J5CWBGeNAT4LUMMamFKmNZR+jRxyvM5+Vv65xnFOUfMbhGtBb9w02+QSqEOTm
	 E3eKsBsuMDRu8asTdVids2mu7XQeHo5VMaRMHpBWSedZH2LknaqKySVZQnB3mjVv0s5o+
	 43ut6CzqS9jpmIXJ+b7j1dEpFa4CsUGR/49gci/hPYc+/EGMSw4H0Cs1fYv4bvuP6UIJM
	 lxYEnt4WLurjiEzn1clnPup4hWQ1QsLRbwFqpdI73vLjlpw5G0OeYZdTQcDoivTlVkcin
	 cc8cz1o0O5sLJGheu9pA5vrubz42lDbuOjpL/etrlRop3iUMopKcWO+4ElRrgHREGiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626635;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=3PPVjp5vCTfg6MxQPxtCV5oZkueSXf2WH0zWl6grIdU=;
	b=A1f0a4ljdsErLDQewD5PKkWGngRSvXNrFdm1HrAbNWSY7ltRUiDsmJUGLx0FWB0nU55E
	 dorQuTvN9AWX3y3PSedt/Z/KVISeS1ryj4uBiTG4tPV916chU83HcgB0xoXBvMQhe1Fqx
	 MTtrJs7hmcHSQ3LxInqz4TI5ZeUPur2mOwtczJcGxyhKg/6YPgMIAyciHgSrv9i99HbOl
	 9m/XldHUsI0CRvOv1xKAMlbAR0TqglMfakYbgC483/gWIY1TdhRtOfPxd+iryeMP4JtF9
	 kPWNhQmAiw8+JRPsMg5suSOFVXIcblfnDb9LwgaprfYKINzQGMRveW/KFbu8aZoe82g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="dD/Mg5Xb";
	arc=none smtp.remote-ip=91.218.175.181
Received: from mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC35A606A321
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 06:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC35A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dD/Mg5Xb
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Z5Z+ekbLj2v2Rzn/Eh+U9iazDq+SyOrPKuEZybr97U0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796626632; v=1; x=1797231432;
 b=dD/Mg5Xbt55IgAm/1YDmQcVwPa28bIEXXHGaVbNe0A+WhdLNGhHPyinW3kmDrxNPYpeWvGzh
 lunGuS82xiUAbTQMLE8NIyP5pA2AYwgnisc7r1WGANTT0SjPdLUrovOFAUaNXM0jZsnfw28JWkl
 WJ6x7eVnCxp55PhFERXBBIsQ=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 5aab666c4d888ada;
	Mon, 07 Dec 2026 06:57:12 +0000
X-Mizu-Trace-ID: 5aab666c4d888ada
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Mon, 07 Dec 2026 14:57:05 +0800
Subject: [PATCH] selftests/run_kselftest.sh: Reject missing option
 arguments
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-selftest_args-v1-1-8fada8840e86@kylinos.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA3EVNrSq4iIiX/siFjJxCKId
 zfq8lu8t5EgMIQ+2UYBfxb+TQlFnpH7tlMPxV0yGW2ehdEPJRh9hMSmDb0oa9/dC1670htKzRz
 geb1+VX1bFjvAxXNC+34AVHAAoHEAAAA=
X-Change-ID: 20261203-selftest_args-bb8d7ef0c4f2
To: Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Hangbin Liu <liuhangbin@kylinos.cn>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

Some options consume two positional parameters with shift 2. If one
of these options is the last parameter, shift 2 fails. In shells that
continue after the failed shift, the parser sees the same option again
and repeats the error "shift: 2: shift count out of range".

Check for a missing or empty argument before shifting. Report which
option requires an argument on stderr and exit with status 1.

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 tools/testing/selftests/run_kselftest.sh | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/testing/selftests/run_kselftest.sh b/tools/testing/selftests/run_kselftest.sh
index e11b0e93ba41..4a98a5924ca2 100755
--- a/tools/testing/selftests/run_kselftest.sh
+++ b/tools/testing/selftests/run_kselftest.sh
@@ -36,6 +36,13 @@ EOF
 	exit $1
 }
 
+require_arg() {
+	if [ -z "${2:-}" ]; then
+		echo "ERROR: $1 requires an argument" >&2
+		exit 1
+	fi
+}
+
 COLLECTIONS=""
 TESTS=""
 SKIP=""
@@ -78,12 +85,15 @@ while true; do
 				shift
 			fi ;;
 		-t | --test)
+			require_arg "$1" "$2"
 			TESTS="$TESTS $2"
 			shift 2 ;;
 		-S | --skip)
+			require_arg "$1" "$2"
 			SKIP="$SKIP $2"
 			shift 2 ;;
 		-c | --collection)
+			require_arg "$1" "$2"
 			COLLECTIONS="$COLLECTIONS $2"
 			shift 2 ;;
 		-l | --list)
@@ -99,6 +109,7 @@ while true; do
 			RUN_IN_NETNS=1
 			shift ;;
 		-o | --override-timeout)
+			require_arg "$1" "$2"
 			kselftest_override_timeout="$2"
 			shift 2 ;;
 		-h | --help)

---
base-commit: e2da854fcfb0e98b944e79c46eeb8350fca938c7
change-id: 20261203-selftest_args-bb8d7ef0c4f2

Best regards,
--  
Hangbin Liu <liuhangbin@kylinos.cn>

