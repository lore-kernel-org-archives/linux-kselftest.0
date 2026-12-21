Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828658;
	b=M5nvOAqis3t+HGqxztlMGJe7BWy/o4srpXYHD8L2Z5hgt9IV7wMrmFG5/kwTW972FL60
	 OqEGHheqGz2qwap9Rx/sBLk5hMllT7NJ+y1Jp+aTIOvMIQzjWm2j018raYfk2YGf76RLt
	 yPhhRbgJc5gQD8Muk5ehB+lZiXkdOEJ0KDp3Nec8nOxmaTLK7pAUdxtHvG6a44YxgPVfJ
	 VGQZZMUc+d9eV26gm3/L0oL7Q9MdtlQXMSTNvypl6TO0izx7Dyhf3/gEiQJXs7HLtLPiD
	 zLNAEGIlH0sYiUuhh6BpgtyKbbjEv0HsIOFJLecHuuRP9zXSRNqGSsuPbCG5fYhYsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+wzdJLntzwj/igpNAsWiYsrGcxXPP+HpQI6ih9rnAGo=;
	b=4skvZbTVZvoxKIeJq5ybMXuSGLZjDoeukNpI6UIVCeCyUKxUSb8hNNQfW5GCvYDQwW4z
	 pLahxF9TbfSMXl3Pty2Gj2Tvt0soghFfYv/ElX1BIBIudHZvnVS0fmGPQId194DGbCdji
	 0/eVtpJnW979CpsnxH4MYO97ckz4Gdaml4hcKIoJ3kpfGSoN/tbhLvHadZcpEXd5fGo03
	 +kmkHb7ckYPr312JhqXp1VWpYNFKzljffixlWyDII8FUFVE2uum4ZuM5G5T9d9m83KiGe
	 eZFzRwQXMrDKTilAn82Cy/clzOAqxCcaNSvwXGZR5onlrWpHQBBE0HPfk96lD4Jme7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rmKhY/py";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A30A606A31A
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 04:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A30A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rmKhY/py
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ac0618b8fso874389eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 20:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797828656; x=1798433456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wzdJLntzwj/igpNAsWiYsrGcxXPP+HpQI6ih9rnAGo=;
        b=rmKhY/pyVgRUqnoCZjfJqscTqVs3S0I2tuoUZ2rd5V0KGqnT6BEyQuJrFqBxjTztNg
         mNOP0fV1eAg8YhX1sjSJWoP7Rq3Ynqs54dyWnwc/ulVbkjTIJL3FhqkyOJFTY9xbNDxU
         htyOalRk9UvVCJhnA7SdN5U779pTwg+xk8pkemqYFWu0XhBsHJjkI7bsk+eoWiWuEaT9
         HaXiypDFxZLLycj69uVJdNmLwfXc4AcTGAsOsw6tgZBLiCHur+fvAGgko1jhOckDdbZV
         uv3kM44rcesJa8tDHxK09IKVPgonNyFy34xBcjFeN5ZNJvtUO2FM6co7JwBqeXm8yIDt
         vIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828656; x=1798433456;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+wzdJLntzwj/igpNAsWiYsrGcxXPP+HpQI6ih9rnAGo=;
        b=HucNDeQLjy6FlN/j360Dx0xG3g0EelBCrBMp0+KsGu4gEE25L3+dWqL8iK5pn64nZp
         lghVWzpdho9isaH9HNvXNiCY+ZE+HLnvFvtYySTYxA7iYJciFhlzOdD4WCjIa/pb8YUk
         pBdS/tJcIghdJmlzNw4EyCIC6MHzVPDTA595PFq6I0PVQI986YggBV5ARMHW79dUa/MJ
         7a0OmcxhOb9Wew4g2eV4usrO7X2dneGwuv/r7A0k078QgkaaqwNqFc9cJR2zLoPWpGMz
         iSvIWAIGE1P+YfGhDpwS0H+mdjyw25kHkJTroEXRYNZDUUbLHt2xHriT2/Z79TbINUlC
         Bsmw==
X-Gm-Message-State: AB4q+uGL2LL4GvBMJ6M95AN2Nxj8tudY3vDN4JVDyA7SCm7ydq9d0Q/J
	JumuYG8TWpJ0JX8201L6XSN2DXcY3ZNpdAbGgDgrfYKP2guaa/rZdVD2
X-Gm-Gg: AZFdTZfu+FRrXIo+7XoYIQSf7ShQ/5WLif4/tGqI9w+FjsLPa+9SskwIpA7HU3i6CsZ
	ZuJmh1eXG6uX6UPJ3PP/fcb+ORYj8dy3IPBT4nmIRK6YPJH1XWN12K0M8MKlPbw8zn6gHHeRPCL
	HGrle0SmGZONylPp9bv2wM1YWDrniLRdkfb68q4ushcoYtjxNZNG8Bi4dLxTF2OqcHHOW2o5vRm
	KplSOGW/iRVGtYZlS14QLzj6ACUUfZWn1O5cBA1hBGdUVFhTEtIGvOaiW2Fzh26UHtUjboOVtJe
	eMcptihighowqiklzW39tnygA/PFigqdebIVTKoR+UWybHYOCytAXkgnqQDdVXh84OH95ZwAHK0
	91xHD3roCsQqEQm6VllzS0BCw8sKffA1dACGArF7/e1gbp7bVkUOCi9z5j+cgp9ojHwgaUbLI9o
	6nuDN8NXjlu8ZdvXMjfZFyz8XT1HpKU6hFt70h3MCzzxTsXdEsjYLKfkWxv8WJKJiLxiZ/gekgg
	4r3hD0c/TN4L/r9kONYITkHq9FIigtPAGeJfj4SZEX6tRLdIsNeCmeZrTJptnuk0qQq9WjDTCsa
	lJXmqI1xnNcQ1H1m71r4Rpe0X4NMJ8bjgoYF6GAyLhSbvwZxvjGoWCdGQLGb2tqdKBbLB2RGpDE
	b0cQ=
X-Received: by 2002:a05:7300:8193:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a9ce9fb35mr8508563eec.1.1797828656195;
        Sun, 20 Dec 2026 20:50:56 -0800 (PST)
Received: from [192.168.1.1] ([108.210.242.214])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20795134eec.17.2026.12.20.20.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:50:55 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org, Brendan Jackman <brendan.jackman@linux.dev>, Hangbin Liu <hangbin.liu@linux.dev>, linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/run_kselftest.sh: Report failures for missing
 collections
Date: Mon, 21 Dec 2026 12:50:37 +0800
Message-ID: <179782863722.34224.13529767765107963232@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The KTAP plan counts every selected test in kselftest-list.txt. If the
runner cannot enter a collection directory, it skips run_many() without
reporting any results for that collection. The failure count stays at
zero, so a job can succeed without running a single test.

For example, in a temporary kselftest installation, move the
kselftest_harness directory aside and run:

  ./run_kselftest.sh -c kselftest_harness

The runner prints a plan of 1..1, reports zero passes and zero failures
and exits with status 0.

Report a failure for each selected test in the inaccessible collection
and continue with the next one. This keeps the results in sync with the
plan and lets the usual exit status handling honor --no-error-on-fail.

Tested with dash and bash using installed kselftest_harness and size
tests, including partial installations, filtering and dry runs.

OpenAI Codex helped find and reproduce this runner bug, write the fix
and changelog, and test it in response to a request to check selftest
coverage and report a reproducible failure.

Fixes: 2964f6b816c2 ("selftests: Use ktap helpers for runner.sh")
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
 tools/testing/selftests/run_kselftest.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/run_kselftest.sh b/tools/testing/selftests/run_kselftest.sh
index e11b0e93b..c5ec09d05 100755
--- a/tools/testing/selftests/run_kselftest.sh
+++ b/tools/testing/selftests/run_kselftest.sh
@@ -151,7 +151,13 @@ ktap_set_plan "$total"
 for collection in $collections ; do
 	[ -w /dev/kmsg ] && echo "kselftest: Running tests in $collection" >> /dev/kmsg
 	tests=$(echo "$available" | grep "^$collection:" | cut -d: -f2)
-	$dryrun cd "$collection" && $dryrun run_many $tests
+	if ! $dryrun cd "$collection" ; then
+		for test in $tests ; do
+			ktap_test_fail "selftests: $collection: $test"
+		done
+		continue
+	fi
+	$dryrun run_many $tests
 	$dryrun cd "$curdir"
 done
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

