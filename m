Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176545;
	b=KjoqyiMVZG3FULROpYz6y4I588PyFKe9/SaxJrf9g1a6AyxFELYoPtr+gOGZOa+4gHIR
	 ePViN8QQYMetcG1zsyVmrZzRTiL9cHMIXbG4AQzZWTh5SUulDy6ZEZUoYVH0fgB4h3O6N
	 Z0moV5vXGpgHvr5pLmxWYUKD1kJ5/FFjWObYGS+qiltThiJP9NW028iK3VMagrZID1NVl
	 7ehQ6zuzZsqPuSdLas2StK8cjrDrkC+mhXtMH2xF1gOleOKoZ9V6ike4CuMon2u9nPfCK
	 3OPlI+/7b1wk3r3tFPq+cIAQUL2xLgSNrF7ubxjhUw0oChntjxcQ6oRohgxMHkLemPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
	b=TuooI5E8YDNaELXv0WmA+dJs4VZjUzt8LlJ5auMRRD5t43VR80gDkdHZ5Y34GT+ZRFIV
	 1+sc2rGWBEd06/kX8JZPTkWhA+ZDjLG8T2iZ2wEOqfcKX9NhOhU1dLiwS3aFRfS/yS/3F
	 bm0piOnhR8+hfD5pHPOAWVrATXvU43E8JWfhmy+0e3GIU/qeee+0LIiZnusXpVlYh/0Aa
	 KlelsJ9rUHjEHVhchJeA7ueMMt6w6+b1JFdTt4iHp4702O/loH0p6gRcVHC1CxSIkym7P
	 Uzhu77HpzTc2wzrjiPcNqSx888k3+FJ9KSPquPKHpwCHqAnvPNd+oyB5YT3bTelx9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyH+izMY;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE221606A32C
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 15:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE221606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyH+izMY
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b8b7405d17so840906a91.0
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 07:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176544; x=1797781344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
        b=QyH+izMYDSF0DHDSlv5g4uJukGVrqc3sdBfyixvakaxmhHej2JwFFkgInv9iH0KDou
         SpjvtFgqFrzwsU96M6HTJy3msoK8f9gpOABl2+dCan2MqZsw9aMJZLacOdukd9AF8UTk
         c1T2ZZeMsFhwPI/blAyVHj96pEBEfl8moj6kght5y0wCpzFuRq7YJTj3ZmMRGIL5Jei4
         35yWLGNOavV0yohngT+m3watzdNth/FZ8hZ8G4y8PMfXh9XUBdHi9S5Y/cSjAtGvL0M7
         daOadywDV4T4QkcsmZmHX0poqlmmhe9tTl/3uNvLl+HQsAicYAcJmTwTPLgSAxTQwjy/
         yIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176544; x=1797781344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
        b=XP8f7VmSZM5u99Hp5yaalH6IqTu+O63UyZS/a3zWu3DevoYoLhSqSgoTzcfRlLRZqO
         KKbuQkznzC2tOUVkUtOFgfqLfh1RRRCWGQqO1bn8UrvoL5JwQXTrcG/qHrYREY4s2aws
         8KAXsjtULpJDa2W92mMG1rT0YekAcrp7TJhVuLzRQgAPnTrAMGCyWZzhBq1fl1iZD6sU
         VTchPXxmuDmRZcBg6kN6Gu80ap4p/wBQCBn2gYo1JK7pOuX104fTrRpFpIfVrN+/7R5K
         U4IvOGeI5I26X8PcfKcu44KwJOqPP/prQfKVE4vvz0zTjN42AYOvnJCPGaNyyp75HttR
         zudg==
X-Forwarded-Encrypted: i=1; AL+hErFVNZvS/VUWjeHOh5GRAp/fl5c0Wvmn+jjfbi0G1rcacpCPgu6zc/FCB+4VIkAt55JJmqyHFh5GGL6NouPSdzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2i2sLvT4Dl033ITZMjfDGevZxbNv5XLrmDUvrkMUrg+KVatoj
	on103l2Wdqao3jrdaAofR3Po/g6UjpUdsVNTH0twqOmPWN8TrOJSk4Wp
X-Gm-Gg: AZFdTZfyX/qZ4ewJMn+ljOLhvDl6wByxDBuUOqnKRWQq6b68X/1z8H605lDqTlPM50J
	/IyCB/qeCdF2ZN/1mMuGqQsDQa1Ux9qz4iXsopsrCh1v2tpRTClH4jW/RgpQd16WU3LkuYF7FfB
	CyFDh6JOl2zMBHvWcEsVhjxB0fL2k0zYSU7Lglde7Q3UdVCOcYns4pwOAoy9RuBrgDgcQ3eicoc
	Gmqz2A2u1k6rmM7dX/kDuIuO4irihA017tH77fxvsgJ2IpayHG3JXjRFoxa00yS32wvdKMtILYb
	JwKa6UJcdnUnrte1ZKobtzWX+o0DifLjYJ/BSFXAOE1RNpPiwq51hmPYkJUfOQrKaE8BjwOw/t1
	poQ189ODq5626PEAotDdYqCGpiVw07FNoiB/xvmd+bwrpDFmPViWz+PysUK0whsOKp/3qmMCWBX
	Z34mlfp38/crPiADXIyU8eKmpSXTGylIQ1d0kojpvL/VuMcTcoj+qO+HoExw+eKM5ayKPHc1xru
	8VafsgNC+XWSpZR5Vu5tFsxB3S54V+v1MDGqfm8RRN4TKyD4x1AJ7MggYA20gS+wReBZDc1xkLc
	ClAIk14C1r/q9at/Wa7dvyVLOsrbmiAth/8CmDG70y/Rflk+U/Mhvdn/I1BltKaqP/Fmb7jARuU
	wEyu4
X-Received: by 2002:a17:90b:1b12:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b8e069693emr2992465a91.30.1797176544038;
        Sun, 13 Dec 2026 07:42:24 -0800 (PST)
Received: from mac (ec2-54-46-109-165.ap-east-1.compute.amazonaws.com. [54.46.109.165])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm11046614a91.2.2026.12.13.07.42.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:42:23 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: shuah@kernel.org
Cc: corbet@lwn.net,
	rdunlap@infradead.org,
	linux-kselftest@vger.kernel.org,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kselftest: run tests when timeout lacks --foreground
Date: Sun, 13 Dec 2026 23:42:09 +0800
Message-ID: <20261213154209.56642-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The runner uses nested timeouts when /usr/bin/timeout is executable.
BusyBox timeout rejects --foreground and exits before starting the
test. On Alpine, even a test that would exit successfully is reported
as failed.

Probe for --foreground before invoking the nested timeouts. When the
option is unavailable, report that the deadline is disabled and run
the test directly, as with a missing timeout utility. Keep the nested
commands for compatible implementations so their signal handling
continues to work.

Tested with the installed runner on arm64 Alpine and Debian. The
BusyBox path now runs passing, skipped and failing test fixtures and
reports their results. A long-running fixture completes when timeout
is incompatible or missing. The GNU path still reports a timeout
with status 124 and terminates the test's child process.

AI assistance: OpenAI Codex identified the issue, prepared the code,
documentation and changelog, and wrote and ran the regression checks.

Fixes: 651e0d881461 ("kselftest/runner: allow to properly deliver signals to tests")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 Documentation/dev-tools/kselftest.rst       |  4 ++++
 tools/testing/selftests/kselftest/runner.sh | 15 +++++++++------
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/dev-tools/kselftest.rst b/Documentation/dev-tools/kselftest.rst
index 0772525cb..fa718453e 100644
--- a/Documentation/dev-tools/kselftest.rst
+++ b/Documentation/dev-tools/kselftest.rst
@@ -241,6 +241,10 @@ one would use::
 
    $ ./run_kselftest.sh --override-timeout 165
 
+The runner enforces the deadline with ``/usr/bin/timeout`` when it supports
+``--foreground``. Without a compatible utility, the runner executes tests
+directly.
+
 You can look at the TAP output to see if you ran into the timeout. Test
 runners which know a test must run under a specific time can then optionally
 treat these timeouts then as fatal.
diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
index 45fb8ec38..c51fcbecc 100644
--- a/tools/testing/selftests/kselftest/runner.sh
+++ b/tools/testing/selftests/kselftest/runner.sh
@@ -46,14 +46,17 @@ tap_timeout()
 	# nommu doesn't support timeout command (missing fork(2))
 	if is_nommu; then
 		echo "timeout isn't supported for NOMMU"
-		$1
-	# Make sure tests will time out if utility is available.
 	elif [ -x /usr/bin/timeout ]; then
-		/usr/bin/timeout --foreground "$kselftest_timeout" \
-			/usr/bin/timeout "$kselftest_timeout" $1
-	else
-		$1
+		# BusyBox timeout does not support --foreground.
+		if /usr/bin/timeout --foreground --help >/dev/null 2>&1; then
+			/usr/bin/timeout --foreground "$kselftest_timeout" \
+				/usr/bin/timeout "$kselftest_timeout" $1
+			return
+		fi
+		echo "Running without a timeout because --foreground is unsupported"
 	fi
+
+	$1
 }
 
 run_one()

base-commit: 1d31c4e963b8e341d86f218b26c75bcd1107b79a
-- 
2.50.1 (Apple Git-155)

