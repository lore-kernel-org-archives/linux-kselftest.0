Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797474263;
	b=3t9wZu/u6M/likpO1BvAHoXXrPFnr5XSLjfQ7qyY6oGH/XiUyI9irOHlY0tIPxyvf6Vl
	 iaxt/CUSljVAJXBnTj8OK2aOMHgSpXGLiPUmfElQnE3YUL8H25yJbPOs3meAcurLEVkhj
	 uatNRqTirNH/UjbUjivsd5k0lvSE3OGxa6AmybDYdQ/vHCoJFKop0cp+PuNqAav5lBzJt
	 MtNG2J3SOKgLm9gC/ChNTc+wP+tOfv1dtCaN6CVMQMvT16Hf6o4ZpmHDdmLaEifW7XRcl
	 kydy32kzQWkdt2hioyCrL+vbTmPDXcYs+ian7IL89sxltgOdHbCdo/BATZMyZuM1lFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
	b=HOQjdi75xOUWIPeJTWzbL27zWEVHPqnr+aB7TFBzis8ISGw5jUuBKQ4IEV/oYLP5mRv4
	 JFf+nxtqI4t0aeGioHw+s04eTtK5ZWw74h2a1NlPEaIeS1L6QiJCvAIQMDCAKAJllY/oT
	 T8pQb8qkfiTmdeSk4ctm6Ua2OyM7nANu7cahzEALaUjpimRVPr0v2nNeDxU5SbMc0lZd0
	 nP7PUbtdROpAcPaLkha4+Evi2ByIygTOlfyq23DA5lyT9Ih8hfKenfdZS4Tjlq+oo8MLb
	 KJQsf3ReaXBnhZBJ1s/W6U3p/e+04WKvsTz8TUxk33MjkBVf10wk6tI9GGswem/ZIDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ldNxZe/3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B91606A321
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 02:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B91606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldNxZe/3
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-680abd73e24so48223d50.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 18:24:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797474262; cv=none;
        d=google.com; s=arc-20260327;
        b=G+0x1k5BbWV3w37bWL9MRI6iZiFKU0YLrfhsfVJcBMT1lXjepwBmG8Ppp4QL++BLkb
         75jmHR5eEZyxqYapTdeAANT8f/sMd9H78Bv1dMpKtW1FOyGPhb5FLAbJTjmtXYGUT8Dq
         0O+CChAnksgSQdtOzG0X9WhbydElMwlAVwAmIGoHeCqnss6ii/PbQVZFPX7rAmKoXbPD
         QLlWfxkr5D+l0Y6Ov//NqHBBsJJL/lT7ID5RmV0ujC5BKNQuK30gppCcm3biN8HF08A9
         np4NLGV9LkLklYaID34Ck+ajGToHOy6Tj3EbVW2QcvGe705nRC0g1GkbzZfvP2howTon
         id+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
        fh=cZmYleH0+vouHYWUQJJUI0ry0JlwtPr9l+6BPYWsUCI=;
        b=CmlOeSPUM5FsnacY6phuYMlOJkKNrF6kp3Y0cIaAbxoBhvuKlDlrwfd6eJuQwQSwIj
         C2oT5syHTOf/B1fncJ9nRW2Bq6rcIdnKTOnwVwj58qRKR5rQKbs/6Bsdw0AxAXbb3l1a
         CvnlNdvgtmGV41u9tcUDxilcmoVYNuEeEOzgjdJ2zlXEVZo3qT2po4R/6XfKP6CCRtas
         f8mMG1+RKkesFQGR5pkjMPqQXXA5X7vlwy+F9hgR918t7Eklap4IYqK/FMXJ6TTyoR4n
         3D1Ay3gEEMA4GRNGl3wEQnM5J6oN7JvwW9zCTf9lcJJwp4xUbz02Wkn4xOaKGeh/exCl
         tTnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474262; x=1798079062; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
        b=ldNxZe/3P/6twZ6z2uTsWLV6UuM4I69l8It3DU+KpWWcGH2s02sP9dCBM/Trs5QvBK
         8ARIBlEGYSbm0mFWgZ1JHCvLTiUnH6dgY7KXB2cwbz45iEnptoDGDgeUAn5LsQr+h6Y7
         fYXlwXDLRJMhHb+U4wh6Y8dSYiDgM6fnvFte6lPzWlh2Z2ozGFP2MEVlHuI6mAXQPgof
         BVT8UwLdnvS0ZNU6dVN3nivA6Ybe+Pm1pWhdOwgcYpW5Feo+xKCiy5IsH/26UjIiJ/j0
         K7MHTorF/pGZ8QC5Neexa1YG9hl3K0aLFjbHvRPJxjCShWvJ28YqR/ZfLbwPpII8Q9E7
         4mog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474262; x=1798079062;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
        b=LztOV1F++KOAlevUWZOv9C315Ymf+uNulBEKmFeWMA64byOcgQzaQTfp2cNjXzq8w2
         V3b30DzOUDqKKYT4C1juGV57fSzLW4Y8kgwMbaUFDrd3N8IZKoHuch3M4YYLC4/aD7u0
         m9j55fy+ilWQVMbeNk/9yuqTZmnuH2V1oySCXGt6MGMqCNTbyxuk9/x/REjZtGN3SdPe
         W8tVrRm75Xv4RyjJw//tCDiA6Sy8R4yIvs3FE5LA1XySJPny/BNuI3CHcqRlPLTLaayF
         k+65UKCWACqsBugttzApDHAjSLqgFYu0/4188q0zHim+OyxN1bJX4rXocoViOpmBkoJx
         VdVQ==
X-Forwarded-Encrypted: i=1; AL+hErEJYtYgepv5IuEkoxbssqX9dR5wKBRNASFtFtUEsgofCvvNYnu5QxAM994ougXFW6ZUPm8g7blVqwhszFm3VTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2rco0EsJsJL4uZEJkLUdJm9WJz4DIFEQEt47RF1IDZ1UZxT05
	uIJkrTlyA5NsMeIJIV+X4AlhpO0d2kZMCzDfG4CWHqX8fU14GybXB/OpsplHqPr1bf1d/O59RUJ
	gyM+Py1OtuBzY+OrveNonrY3Pcuro5Zw=
X-Gm-Gg: AZFdTZf94m8grB0A+JLIhTD3R4DGSTgpU3PZu+WrwRvBJlpbFTqyED0+gP3m/vNTAS6
	UOsMfFHCHKUGJ9z3pdi8SyjZL0PyaIwgUJtUQU7/QtHAbWV2nbvEXltWts4enJXQNPEu3F5W+rE
	ubGQNr4FIUkfPvkpRIyih2JlliZeLQaLNA8C7nnXTpDeu9MO4zZEvhjXD9VfwxA2R9i8D0HafsP
	b2ixUvgabAklu31a3fNEqBQx9IzK/1BFLxiggfitBlbXMNS0FtpFMLIS0F30Vks3kL6oMoT/PaD
	D5G2chLtdc+SsXmA2uSO5AiJjxSxfn7vBF9YkCiJFE19UNfrQrXZZdbh0pHCMX0ptB5qCGj7Y5l
	PpiKCdA0/WUCSDqMMbCRRqw0D3lpZqBNExo5a0hM54JaeSXlLUU0K4beE
X-Received: by 2002:a05:690e:b82:b0:680:6dd1:5fe6 with SMTP id
 956f58d0204a3-680bd62b465mr305062d50.4.1797474262047; Wed, 16 Dec 2026
 18:24:22 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 18:24:21 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: cecwxf@gmail.com
Date: Wed, 16 Dec 2026 18:24:21 -0800
X-Gm-Features: Aa3M54qUETb6d_4_dp32m3LykVCHfq-Ew-1nA9OkVmzZl9co6UaMMWcWLoGTdzs
Message-ID: <CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiuJ6z-V0uUXA@mail.gmail.com>
Subject: [PATCH] selftests/damon/damos_quota_goal: fix false passes
To: sj@kernel.org
Cc: shuah@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: saiph.wang <cecwxf@gmail.com>

If access_memory exits early, the test can pass without checking
all quota goal scores.  Fail the test if access_memory exits with
an error or any scores remain untested.

Fixes: f1c07c0a1662 ("selftests/damon: add a test for DAMOS quota goal")
Signed-off-by: saiph.wang <cecwxf@gmail.com>
---
Testing (arm64 QEMU, TCG)

On damon/for-next 40075f344d27 with DAMON_VADDR and DAMON_SYSFS,
all 51 DAMON KUnit cases passed. The real workload passed before and
after the fix. Replacing access_memory with a script that immediately
exits with status 0 or 1 reproduced the false pass in both cases.
With the fix, the test returned 1 in both cases.

For the full DAMON configuration, mm-new 4e808629daee provided
folio_clear_lru_refs(), which paddr.c needs but the for-next snapshot
lacks. The same 12 of 15 selftests passed before and after the fix.
Two tests (sysfs.py and sysfs_no_op_commit_break.py) lacked drgn in
the guest. The working set estimation test exceeded its error limit.

On sj/linux damon/next 8b95c5243756 the checks need to go after
kdamonds.stop(). With that adjustment, the three workload cases
gave the same results using that branch's selftests on the for-next
kernel. The monitor was off after each run.

 tools/testing/selftests/damon/damos_quota_goal.py | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_quota_goal.py
b/tools/testing/selftests/damon/damos_quota_goal.py
index fed033a0afdf..2c5e4a825edb 100755
--- a/tools/testing/selftests/damon/damos_quota_goal.py
+++ b/tools/testing/selftests/damon/damos_quota_goal.py
@@ -79,5 +79,12 @@ def main():
             exit(1)
         last_effective_bytes = goal.effective_bytes

+    if proc.returncode != 0:
+        print('access_memory exited with status %d' % proc.returncode)
+        exit(1)
+    if score_values_to_test:
+        print('untested quota goal scores: %s' % score_values_to_test)
+        exit(1)
+
 if __name__ == '__main__':
     main()

base-commit: 40075f344d27515e6d6b9ed54e22d6b0de0d0b66
-- 
2.43.0
