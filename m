Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906498;
	b=M82MT7w/2RDelrwzIeTwHbCCVdju4ZOf/FqNx1HbUwKje66+FLDM0iRaW/8tRb8ZiP1i
	 pcqDgbwYuNbz6Irt4N5TP1D9VyytmuddqSFXL6cs/Dlm33+M4go2BkIvzj6bdnEQiA4As
	 L3MNv/ER7o1MWn8ieV2qCm5ZYvXQArIO7G4GbgnCqXLT7SgUDWxaF69J4dOlEOkxkW+m8
	 j3jQkkGtrHcpump1xxe9Nox1L5oNqrDqaIt2mDYVKX3hLTEHkvFTvfPRWJQM+QD8LYOLE
	 TSF69zeYA76eirIFKOqEC6m8g6frUjeaH4meutbKOvMDUkz02G49ZbOlIlccZhHEY8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i8nzmpbxGWf7PZsXBrD46L0nEj3qbxwR/2bwIkrNflE=;
	b=TRfa3M3D9AV1Gp6m7hV38hpT0pt6J3q3i2Kg2teK7P2thNw2ecHKpv2iQ9isKp/yahIn
	 nplA5/BDF2OglkvisbkUtb55HMvqDZIHcA1nS0NgK/r2lLN689gIW38jCRhnUJLBGVDhV
	 czN2ct2K7TrNTYGFnFlmojPViGQkXWUIytfAMLde2//B5Gw9P/iu5Ch4EqMZQhQs9ZaF7
	 HOEAzu67dJxff14jYBBFJKKfrm1QKNG3bwb3mFoSZ0wwelCUP8kOUc7x43101fd2Nbh4o
	 W7ifwBWPiBWgUGGgpcvE5R4bzVM97BCfhX4Ak1HJlZwKbt4kzCd/uvzpM9xMiTTW8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAVTOmUV;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083A4606A333
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 02:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083A4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAVTOmUV
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so718920eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 18:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906496; x=1798511296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8nzmpbxGWf7PZsXBrD46L0nEj3qbxwR/2bwIkrNflE=;
        b=aAVTOmUVQrZ4MqC5A5gRVfMze11IJVNvjOg+SlxzvL5Aqmmxf5gha/eeR2bfflB71C
         yCWHH7GzCt8zX3iveNtfk3YYspv7yfWnfKSdMc6TRWKmkm4706AJypAMV67JP5w0q2zr
         +jgha25FkQpFEfHQAEtLOcUa1oFtSsyxp+N7V6AULkXB06ISSNURET9hZFywTgDRTMHd
         0Q1cxqbPvAXPcY5+WBOXSIxS0Qae8vUI9EA8oSWqEVoVT1Flejuy3Gbyn+BeQJz+31IZ
         WaDo2XiBeHVuDy1YVw1poAmlzT2xkLcYiHPP4oTESLrLxkgLjSEtklmZmMhGtqFBWkvN
         mQdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906496; x=1798511296;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i8nzmpbxGWf7PZsXBrD46L0nEj3qbxwR/2bwIkrNflE=;
        b=nD2uHgUSvtIzNETt+qk/vQG09K5r1N/J2QsLxZKgFcy1OBCo9x0sKdYoBNO8ee47xo
         MAwqRlIpQdmuqLdgSXMbVOPHqbngYKqzMsL9VRcjNl4hdJWKv+JKN+6J+e+d/+T/apfv
         OPdN2bN2hmZvrKqg96CPZeyoSsgqRzarjPFKthRy1fA3G9uKE4REfFMV0vcB1c9pZx7p
         jlEN4nsljRzyTp3WZdq8X6cimw7iPcjEEnrBenS0u/k2APylvwptWHVQD/Gd1eohn8Nj
         OFL7wsNTunTHbRmvrnX1TUCtSUhPgvXEamkVCZzeUHSvvT/nW2iG5ks5cjlRzWuNSZwT
         C7fQ==
X-Forwarded-Encrypted: i=1; AL+hErGOv5lKoeEqJ2CcalYqstI6bCHzE6NHEqMUA4LpxquKxXZ116QFKUrrfegCAAr5eLzHhATzMrg+9CeStmZw4jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1/y0/WpM4Y9Wteppve9XRHNG7BAepGCLM5ycTY3k/wS7QOvp2
	gLzIfSHoWN6W6LZYL2+ylJ4Qp/ZRSQQ07n1owVS84sJWCvF8aBrd3goN
X-Gm-Gg: AZFdTZfO509NgkIsjI+vsUAwqWVHWlErwS5OxoQab4TKnpbx9pZsH2U4DmNL/Xu137z
	XifHcVS270P/h4wT4MtQidiNtouNXjI1DVw5IMid+kk5bdKzjErOFL+Pv+e2GYsNwGX6AY4p3Es
	W30Kw1AdZs4GgLG5xfOUlOZn97QwMhqdPDQ4HnTFEmiKyGPrc374cOw5DjAfSZk2nN8o8Ix5n6N
	sq0K24GSTwma7dYhFJU23uJZeGBXQ3glqvEDcpHQap9uwllmxgiWZxQFmX5kiaLe3/96TQGG3nQ
	oOm48wP7UYTw324oFibddtPuXJbJjRM1rY9EpLtTcQhVXODTVi6bZddOHizWqcFFwIHyvqFWg0f
	p8rAkz0DH/FeUwJ5fdMPcfx/E2mGkcLnUkB7iGC2TwG31PPGuPi96KvaH91gnJfkowSHqBdmkgI
	CC6kYbyQAQ8p9XvStTKjhiLtmVNs+6f2AdInM+uqrL2s7s46vxTfQddZCKyID73Jfq69CRPYrIW
	Cn3Rxr4fM+/an0zmi/Spk3I8K9BN3EBfQ3sZQp0MDXlzMaPuya9dLjEd8NPgY/cuyuVNJDIKl5t
	opmKznHoaI4SfKxDlRtsZNA6EwvhM8AriZYmeVnvTCcC4Si2XwxnZ26H2e5hzL9C4kOP7VS10V1
	QW6yVK59uTkI2ztLreh/1Q+8x/DAi7XTGeKD3H9Hjtyc2
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr816635eec.32.1797906495986;
        Mon, 21 Dec 2026 18:28:15 -0800 (PST)
Received: from [10.171.23.253] (172-235-44-97.ip.linodeusercontent.com. [172.235.44.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm28867992eec.20.2026.12.21.18.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:28:15 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, Brendan Jackman <brendan.jackman@linux.dev>, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] selftests/run_kselftest.sh: Report failures for missing
 collections
Date: Tue, 22 Dec 2026 10:27:55 +0800
Message-ID: <179790647555.33736.13837188157915614869@gmail.com>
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

If cd fails, run_kselftest.sh skips run_many() for the collection.
None of its tests record a failure, so the runner can return success
without running a single test.

For example, run ./run_kselftest.sh -c size as an unprivileged user
in a readable installation owned by root. With mode 0755 on the size
directory, get_size passes. Change just that directory to 0700 and
repeat the command. Without removing any files, cd now fails but the
runner prints a plan of 1..1, reports no results and exits with status 0.

Report a failure for each selected test, as runner.sh does for a
missing test file. Distinguish a missing directory from one that cannot
be entered and continue with the next collection. This keeps the KTAP
results in sync with the plan and honors --no-error-on-fail.

Tested with dash and bash, including dry runs, filters, mixed
collections and the installed kselftest_harness and size tests.

OpenAI Codex helped investigate this runner failure, implement the
fix, draft the changelog and verify the revision against review feedback.

Fixes: d9e6269e3303 ("selftests/run_kselftest.sh: exit with error if tests fail")
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
Changes in v2:
- Distinguish missing and inaccessible directories in the KTAP warning
  and give the reason on each failed result.
- Point Fixes at the commit that changed the exit status on cd failure.
- Describe the unprivileged reproducer and the missing-file precedent.

 tools/testing/selftests/run_kselftest.sh | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/run_kselftest.sh b/tools/testing/selftests/run_kselftest.sh
index e11b0e93ba4..a971e0d8023 100755
--- a/tools/testing/selftests/run_kselftest.sh
+++ b/tools/testing/selftests/run_kselftest.sh
@@ -151,7 +151,19 @@ ktap_set_plan "$total"
 for collection in $collections ; do
 	[ -w /dev/kmsg ] && echo "kselftest: Running tests in $collection" >> /dev/kmsg
 	tests=$(echo "$available" | grep "^$collection:" | cut -d: -f2)
-	$dryrun cd "$collection" && $dryrun run_many $tests
+	if ! $dryrun cd "$collection" ; then
+		if [ ! -d "$collection" ] ; then
+			reason="collection directory is missing"
+		else
+			reason="cannot enter collection directory"
+		fi
+		ktap_print_msg "Warning: $collection: $reason"
+		for test in $tests ; do
+			ktap_test_fail "selftests: $collection: $test # $reason"
+		done
+		continue
+	fi
+	$dryrun run_many $tests
 	$dryrun cd "$curdir"
 done
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

