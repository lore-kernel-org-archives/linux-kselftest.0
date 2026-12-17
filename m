Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470603;
	b=Hx5dfPPTPKOrsJXU51C7R5RpqWaiAGJJBL8stJX8X58rhfQi7m2DG0wuPLYKSQwCNX6K
	 KJUh0jhJQUt1JdkNLwHCzR3myU1pkbEwP3SkQn3qhG+IPnwaeHiw9KHSmGMA/HXTBV5Dj
	 wkdAE4KMP8tiVCZZfGBqhrLwWWLnTNnTZ8mGDBxVdDoHVPqk3YZ2pQhnkAm3aTWSIoy64
	 uinf+d6SaYBSSYT+/tlxkkKpJp6b/UqzXh8k/6qq0E2dzKloQkMACZSydnOrAyKpuS22S
	 1gx7UgICqTjQesOO3fKtN+mFMOHjgf3Z+W2MOBHGXKZSeBr7Ium+hX1/CS/0+F7tilg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Nw0V2TuC0GMc5hUpidJ/yF0LJ0gfNlhTxYQGtqWQVi8=;
	b=T0PoDtPsNQtofyDDgDUW/vYL3sZjratvL0nDFtrDuWKtAv1UJ7VpNWUvkwXNH0KlCv+f
	 TspBGi6SzE8EUGczlBxoN+jX0hBtmDzhDJNota3iyHyvc9tlUOlCnchnltiCqfqJCq3Co
	 VSLoHR9ZcMLhNNli9Sdu7x1H/GwHSrv6NVp40mnIuejK4soTMDfeTasSJiSIyIaExTWnd
	 0BHJGQpUpWH4TZ5XWMKks2Yc66pSvlRKZZXF2D0PXAwiBVccSRF9KiGS3g6UuyMdFSLRj
	 B35wHM010Y/HU6K0N5tdQKtVt5POKKGB1I85G8F/Z/EloiHkUAM2zmdAKPbndM1B70Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nUe9F8K4;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B349606A337
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 01:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B349606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nUe9F8K4
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4a41f46d629so268431b6e.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 17:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470601; x=1798075401; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nw0V2TuC0GMc5hUpidJ/yF0LJ0gfNlhTxYQGtqWQVi8=;
        b=nUe9F8K4BBlyN0PzjTAKD6pqUrH43xeBXJmVyIDPrkCjruQrKKEznsBv03grx/F5fM
         JOkaay/DQznqk4gcMPDh/mz4aFfJECqFoZyrAcqB+xOLpofyOguxJorRygXzn7O2dkel
         hqLsQxKItz0jnCWs/H6Zz/Ng9HOrkOOuDgCKg8M4D0VMA9BWltxeEiZc5YyzRM18mdcT
         fTfiwz6zeJxf+eCC63jTNXjLHLwDI3mAA5b6lJVY6V76mo/1+5WTKk29UFnNy2tPw4Lf
         Ki6nKqwdu/SQ3KMkVOi+jy9XySWjmiO1NG4ZbY8neJC0nLFbYifQTr2CTUa/97AQK2eM
         hVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470601; x=1798075401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nw0V2TuC0GMc5hUpidJ/yF0LJ0gfNlhTxYQGtqWQVi8=;
        b=WNT5srpje19/8JZQZht+UOwhwAkvS6AaCfl90kz0RR/CWuJDNNfqJCx1Irqv4L2ltr
         r0j3Bd6XjMmcIrwpTZw2mXnJVbq3kj3cw88UCT6uSjWFcslfF980x8wT/pN484HxcWBG
         0HLrLMxsdbyon1Zah8RawiOIOT9aTWt9XVcdCkycHrgJkd/eYQ6QFB8CcNkhwXgQTLbA
         6B9gjKe2epqJgmGHfmtqUFjv9gLq8wO6N5tmwJKTiSOf4OLQ/N9U+PqR8K7cvOvBBvhy
         6Oo+a5FweKdxge0QjazLbmDqzK/qlwip2XA9su14LFtSo1MN3ZCyJ9VnB+LGm4GOOj3B
         +vhw==
X-Forwarded-Encrypted: i=1; AL+hErHiGJg3rI3YCHOMWYg2PKIGoI+HETWwi6ppboDMbP4NPiBWSA5t3RqrrKb4GIxYBC9r5mXZ8pinA5s43EAPL4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUXE8vDC6BSB7BN6Uz6YyaSWaClgjdcHfz7+uR7zf4jDFnIRSh
	FJZTPeyA5jDCbFxNJR1st41Vaq8NNI4Wuj4Plpe53Ss2+c01QPmT46FF+aeXPEbvSwS+aMK7Qj6
	L6enqqQ==
X-Received: from ioit15-n2.prod.google.com ([2002:a05:6602:89cf:20b0:9eb:369f:34e7])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c12d:b0:580:36ec:ef5b
 with SMTP id 5614622812f47-582732c1b39mr140641b6e.29.1797470601340; Wed, 16
 Dec 2026 17:23:21 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:05 +0000
In-Reply-To: <20261217012307.1618576-1-avagin@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217012307.1618576-1-avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217012307.1618576-3-avagin@google.com>
Subject: [PATCH 2/3] selftests/mm: include linux/mman.h in map_fixed_noreplace
 and mremap_test
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

map_fixed_noreplace.c and mremap_test.c use MAP_FIXED_NOREPLACE and
MREMAP_DONTUNMAP, which aren't defined by glibc's <sys/mman.h> before
versions 2.28 and 2.32, respectively. The tests fail to build with older
glibc.

Include <linux/mman.h>, as other mm selftests already do.

No Fixes: tag is added, because this is a test build issue that has
existed since v5.14 and that only affects builds with old glibc versions
(2.28 was released in 2018 and 2.32 in 2020), so anyone affected has most
likely already worked around it.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/map_fixed_noreplace.c | 1 +
 tools/testing/selftests/mm/mremap_test.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/testing/selftests/mm/map_fixed_noreplace.c b/tools/testing/selftests/mm/map_fixed_noreplace.c
index 11241edde7fe..899ae8202e26 100644
--- a/tools/testing/selftests/mm/map_fixed_noreplace.c
+++ b/tools/testing/selftests/mm/map_fixed_noreplace.c
@@ -8,6 +8,7 @@
  */
 
 #include <sys/mman.h>
+#include <linux/mman.h>
 #include <errno.h>
 #include <stdio.h>
 #include <stdlib.h>
diff --git a/tools/testing/selftests/mm/mremap_test.c b/tools/testing/selftests/mm/mremap_test.c
index 31b484517bda..aeb6170d8e36 100644
--- a/tools/testing/selftests/mm/mremap_test.c
+++ b/tools/testing/selftests/mm/mremap_test.c
@@ -12,6 +12,7 @@
 #include <string.h>
 #include <sys/ioctl.h>
 #include <sys/mman.h>
+#include <linux/mman.h>
 #include <syscall.h>
 #include <time.h>
 #include <stdbool.h>
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

