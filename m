Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797486665;
	b=uXzXWmt19Q+HKfkjeL8QK9f2VjWuHtIiOwL6Bym7kAgqK9Hj3GQVIQsNzdImiHTc1VlO
	 geLPfInB117uzthF/ZEfpKsP/RnbzSEEM3xVBzWg04fP6krnxyU5TlYCrq6Ag9VwPXTcK
	 X2FX60stPCGu8YKkOTOhaYWWYR8wmxdkA0FrJx5GiKQkCiMggKO7gCNgXAdslZ8FoBe5X
	 30tY532puHz6BMUURPNbvkCFeY/1Q4uAVYqXNOEd79Velv5v3x1tmMuEX+ggeoNSRLcpH
	 uwAn8L1HLKTz+OIjxZC1yEREy4+lJktqsOgWNeiop1FF+KB6QZGFjQ2t+nqvqP9gRFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
	b=JEuK2TC4XMuDynZng5jfDBozFd9NrecuqusE0ocNF2jWvtHibWqBxBoBNMUbq8PuuUxS
	 bEfsExNjHp9cWXU14Isjja2btHgRMiDGWw1a9uGIarAtfBQ1BDrv2aSQRcEoy/HS8RqBD
	 zI5HM/EYNTzgNu0h6w7CWo0yW1PSDvl4z4VU4RzItGkmc5RgZVEMIOtWuqmgC0VvTEpRn
	 5kA8xQ1svWSTISEcIBmeYEovpvzOaQWR80L/O7Q54KJSnnErQu3B0OvTbFU0c7g+obz7P
	 9eOIjJ1/8Cbnkx1fONP+eaaMfHHFBW4L9889gAxrAKq3p28Z1zOHGlIqxtGwhNujlmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kYEdY1Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFEB606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 05:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FFEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kYEdY1Y
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-680a563013bso48825d50.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 21:51:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797486664; cv=none;
        d=google.com; s=arc-20260327;
        b=g5Lpp/4nYpbkfzvdLKl8myW1Uf321XSjKK7Rs7QOWLw6qN9Abi9J0z4tvZLvnp+JG1
         L8EkF9M7qW6QegTD9FrkZJegxLUhnbUFe7DH0wbmSs0BHkxnk4Jxyz6iJA73scwWvLdz
         8F+7hPtfyvIEdXdDSGNhqEz3D1DwS46Vx322Dg1GyFP2+XudN8Ti0ZJfVXljYPo4AA6i
         Pv6aHkPopXVejQczzxVucHe3DlEdDcgGfX4OuvnR3zffah0BbRsrJmU0AnkLdj30lMXO
         ZlHwe92wcWsjEJR6t4upAqtbt+EplERSZC2aws5nuY/Enqcuy6TgLXBGt+vKiy+NS4om
         Zc7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
        fh=M0rLn80BQpjIDt13xbheZQVBq8Z4Nq0tU/ja+icOjk4=;
        b=oWi4cOEr1q/MKBTYvg2VT2Lf8xEhoFcuPD/iPdn+rdnP8ghNK0Pdw+R6Mz0q+Sol3y
         VLCzaZ+GVABVJf8qPns57vUqjxu0pBSL8WMaZnTVpKMauXn0apQ5oGNtwjGdvvHH6OX4
         tAp4xQxcWQe1bkYoxf1NdgQRsPWKogFUXCrY93Q7sF+G78g282ubkqLCpld0oWHvSd3m
         NKZB7ZGSt/uiDPQ2Fby8EI/cNi1MAiQsdhW5mIKidkR2UXxYYNvgrHOhJgm0+l/HAjdZ
         1smlNMU/qseBfD8uOdEfevnc+OLgaqTvDEqA0gmBrVZjQo0rB2oMVVekHDyB+ED41OLg
         xjwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797486664; x=1798091464; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
        b=0kYEdY1YcWIsvyDezAwlb3zM8okDPD5jfHvZPyx2MPxKhbTn9XsyoN2RXE+vW4v9pN
         87vGNP9zwelRh/vjA80HPlzFrDcmPCXFCemf2dXLnk8Edp5dcst7aMDvufjipueDqMCp
         g46UM653+ND4ZPvfNWj2CrJ91Cpd1IMqIxZYKFa8Tedb+tiOOolgFmkGDJ2yShl43PrA
         5X67XYIcXfo0bkcpJCr6Hbcp5y1p/CcOaN0JnJisTrYHSFAiftIfGINOsrbPym8aBoyM
         7RZS5c/zMQvd56Ixauf4oV1DFK54pXxUX4C8Xrupa50VerTA/RNXKS8aQ1PnrXtdU6SS
         b4VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486664; x=1798091464;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
        b=nqt5R7+GdqvhDt/k2N0oXhqKP2lRMR3mevOAENNTIDowOzTNVQoQagBlUOM8o7gFYj
         fnaUT1Giyil9Ymgkv9CdByCljQvlBQoCjNUlz32fPCgzElbVh8edOmilHxHv9So42Ec8
         dGRotxFMn94+HyYXTNakiUP2CRqJtZ6fEZULWuqGLRYx/VFC6hZMzOdGgvkwm/1J5hhs
         bjVmibfwZ8Ia/ChwWeeyMINnyqPRMVM94HtlYPCdiYo87Ig1MAh8+ujahkA5kFuFDQCH
         z3DLQ7w8DfqvAd5UJbokVU38wd4q4g4ZOXEqVJ0RJEiXZhX0UYIwzVgOJxpx+TIvu+hB
         plvQ==
X-Forwarded-Encrypted: i=1; AL+hErEVEbDDR5gTjRLPiI6XwAVO5FvleiCd6cBBhbTEwLoEGcyKLc0zUiooCfOFjVsCXRei8BVGvBSVT1rQ20qYMeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG54jhG7onAZOaxnwPT/VKgnj6fiZrR2e8DagrwraVzZZD9BbUM
	ZpfFVYZN0xH0+dNZZ59JcXlaiNb0KJ1ZmmAkdKh0Cetqa2EDvF9bZw4BEuFhScNgi2qPIeU5hBW
	y9YezF89JyEqHVhNuIhn0WZgtz4uwVG3lZ4mZXdM=
X-Gm-Gg: AZFdTZcLc1eTdlwZ1YDn0WwDfZVsfw6NbLIpQAV1md3vLYDkFKsNJFumi/50/+XyYME
	/e4ivL6W20hNO7QSycpelJBcAgvi8ck87f0iQIcb1CmK4jeg2BWw2ffWczgzpMfShoECwla16NM
	AQs1dUSqv1B2pADVd/Jcp4Ahf+1lmDupW0UMY4l3uNZLVeYkFrcujBhrH5sLwl/BZFYGcNik29W
	6zPxYokc1uc3W3a+qFbrfByV27gpE2cBFeXuDMsfno+9nHmO47v2Ffl8K9MpZVGgGiGrvxnfJvL
	mkCgpzUgRdK4lsJkExvaCfZNYyXa+Rtfz1f1aM69MYD+WiXnfNfO8f6ZiG/ag9xY5pR5ptcVvn6
	gCpzUX9uT962ZWiT0Jsg08JeynA9nLQ88QRRyARk3ViecxfW9jPfWvZSk
X-Received: by 2002:a05:690e:1202:b0:680:c374:8ea0 with SMTP id
 956f58d0204a3-680c37491damr16324d50.1.1797486664583; Wed, 16 Dec 2026
 21:51:04 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 21:51:04 -0800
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
Date: Wed, 16 Dec 2026 21:51:04 -0800
X-Gm-Features: Aa3M54r88dWou5DMv8-61JdOGBA-7rJLOm3obQrWKUHu0GoqOpnee7BRfTCrocA
Message-ID: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
Subject: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
To: sj@kernel.org
Cc: shuah@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: saiph.wang <cecwxf@gmail.com>

If access_memory exits early, the test prints results only for the
scores it checked.  Warn about the remaining scores so that incomplete
coverage is visible without treating it as a quota goal failure.

Signed-off-by: saiph.wang <cecwxf@gmail.com>
---
Changes since v1:
- Warn about remaining scores instead of failing the test, as
  suggested by SJ Park. Drop the workload exit status check and
  the Fixes tag.
- v1: https://lore.kernel.org/r/CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiuJ6z-V0uUXA@mail.gmail.com/

On arm64 QEMU, the normal workload checked all four scores without
a warning. Replacing access_memory with a script that immediately
exits with status 0 or 1 produced a warning in both cases. The test
still returned 0. Injecting unchanged quota readings still triggered
the existing failure. All 51 DAMON KUnit cases passed.

On mm-new 4e808629daee the same 12 of 15 DAMON selftests passed
before and after the change. Two tests required drgn, which was
unavailable in the guest, and the WSS estimation test exceeded its
error threshold in both runs.

 tools/testing/selftests/damon/damos_quota_goal.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_quota_goal.py
b/tools/testing/selftests/damon/damos_quota_goal.py
index fed033a0afdf..c5d3dbf29e94 100755
--- a/tools/testing/selftests/damon/damos_quota_goal.py
+++ b/tools/testing/selftests/damon/damos_quota_goal.py
@@ -79,5 +79,8 @@ def main():
             exit(1)
         last_effective_bytes = goal.effective_bytes

+    if score_values_to_test:
+        print('WARNING: untested quota goal scores: %s' % score_values_to_test)
+
 if __name__ == '__main__':
     main()

base-commit: 40075f344d27515e6d6b9ed54e22d6b0de0d0b66
-- 
2.43.0
