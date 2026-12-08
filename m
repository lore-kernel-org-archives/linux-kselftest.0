Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773412;
	b=GxIAlo2TLuS4vjXye7DAIxc7JYdPayj/ChWjtrfC6APkEbFMN7RXY/CP+TLt9mo3Co4Z
	 Sqn+rT6aHLmY6goQCtYfflxeMqQLOJQwS3iz70R37FUBqqP7Dl8JHWVtKJ74p0/RKP4tT
	 jAFdYVQWtVv7R27TryucTUHe0dgebNqqImJi/b7UIvV9jtOdjR9v0Cc2xUISSeMHVNfOL
	 76//G5Su10F4kTKhc5bqkAXzWMN2cdVtvitUROtcTH87cRX0vsKS2aecG1RXPUycrUxPh
	 3acwrHlymlnwrUOehXFe4afKUXSGjSmh6LyTLVsc32GhhcJMt0q0zF3PsMpYQscDKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MKbK/NvD9RhoOlsml+yg03asG9OjZtaomjeQHdtgjtA=;
	b=O/bGdOKBNCl8P6xVKLJbjWviOYVjXowXzkPfnPGod+Q1CUXto12sN6HLSnYmHXO5/pzn
	 GvmGoP/4EtKFPV/2PhJuXCNNSIa2byoTesl5jISdL6BX8ZUV/dULaVM37/XfHWnCKWs0a
	 rV40InosuAvf/ET2JkGzHJ2tUJrT6+/3Ybn1CNKKR1tPKe2rKTnSrH+1jlOckq760W7cg
	 uyr8UERUlThOivOrWo1PHw84rqlRG6+JiVGZ3SnkzlPUZM0yoroqv1KeMVaJQFqZRqwx6
	 1OkjDozzMarKpEAmicztChclk3OD+J2sDYgWK+V1wL2zSzLTnn5G4MzIPElZHhNz8Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmw60tTz;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C144606A33F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 23:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C144606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmw60tTz
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-46617932071so228589fac.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 15:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773411; x=1797378211; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKbK/NvD9RhoOlsml+yg03asG9OjZtaomjeQHdtgjtA=;
        b=jmw60tTzPXHBJepFGg92aUv01qwNvhEXw+4l6fVqaNluSxf8JwGEQSkkPD9dcAKE91
         Mggf6grvuZVrkPVG7MhjZztzzTfVnA7y30E/WE6/ZuSnnUkhlzuUaeOQwF9wDFNKV61Q
         Hpy9c1OzUbXiiibLS8+Su9YurzjMeiyhDmnDi1n8CrfGw+jXyCxK5s5elutG0fqPF4AI
         +KsJn+iqKrozjDmhhHmjV/Ujb1BN1DvRQjOrOTbEEoAQrFce6++7L4ro9aseFaABab//
         yCd/+jggWtRDK8adnSP9tjlAhv7H7T1Zct3g4qumcekzz+NHhgLCJlud5NtukNVC19Dk
         h3fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773411; x=1797378211;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKbK/NvD9RhoOlsml+yg03asG9OjZtaomjeQHdtgjtA=;
        b=MEV0fqYcG727EqwUzBWQhmPEBAN+46noyka7DngXoOOW1+t01QCB8R0R5oJuOfytjJ
         oFVoDWMssIy+xA5CmV1VdoHDwmkrvNN7g1h0BSbPUPRZRYzAnnhY164a4EDkBgXqE00m
         Uz1fTr0TNuqiHtVpFFLrRDoEBJ5pa8beerlK75g+0vdWZtfTgMdgp9fLJ/GE7IxRZOKy
         YSFixqlQDVEPZpN4Wm6Zmqfr0vbqu2OOBN2umpP5kyEowJw3Ud1/f5GfbTDahCwAkh21
         tppq0uXf3d1jicapgM9gBSzNVaexIcCaf8Pn0cmJGIQSxls4SXcDi66ZuKvtENrC8jns
         FZbw==
X-Forwarded-Encrypted: i=1; AL+hErF3W99xyc+LUCBU+i/PrNl3szJWWcEXEvjECtOnnLdKyH6w1FKosYpuiDjjUnI42PkK8t3yWnRxsvs7b9fz8bE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KrKmi1GD9xUY1MV2gHiJLzWvKot6j2ht+xzYMEHp2Z36PMR3i
	lKTUgNXymNi74JMUNNsYD4UBfyXcQDHODSNf6wVsnwmY9rH0mGf2wIID1DTTXnMsg3y17EBOgUA
	equxufA==
X-Received: from japr1.prod.google.com ([2002:a05:6638:441:b0:622:be23:dbe4])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1388:b0:4f9:6348:cd3b
 with SMTP id 5614622812f47-57f93dcd8afmr893149b6e.41.1796773411223; Tue, 08
 Dec 2026 15:43:31 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:21 +0000
In-Reply-To: <20261208234322.886919-1-avagin@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208234322.886919-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-3-avagin@google.com>
Subject: [PATCH 2/3] selftests/mm: include linux/mman.h in map_fixed_noreplace
 and mremap_test
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

map_fixed_noreplace.c and mremap_test.c use MAP_FIXED_NOREPLACE and
MREMAP_DONTUNMAP, which aren't defined by glibc's <sys/mman.h> before
versions 2.28 and 2.32, respectively. The tests fail to build with older
glibc.

Include <linux/mman.h>, as other mm selftests already do.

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
2.56.1.987.g2ec0ab4260-goog

