Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470602;
	b=ersAjo3wpcyYk+e79NZkB9RUoAx94d3p6WgQSLMDrt0XCiJjv9HLyV2e5y0Hi5sepexd
	 A+Mv4KmLjuDWIvy/G+YPZY/XBFnRCV12Yiv31LZk5W66ty2FtT2pTprpzpa0wh1aIpuwe
	 i7GUOaiLHJ+pY3fOU2VvbcT4L1fviy0d33ROyZD2cGiyqarFxe9GoV9v4EOCSrS7W83UV
	 YcmJ5vhgD/boSkXZvg5473Cu/8BhRJi+m2s4490Qr2Xhv3+QYqMBLyPcaB1p8vXGBtzlZ
	 AoLeh5N4bYNx2dI4ioT8gfnJ/R0Pp8hSbfqf5BSV0oHtWv1bCCEzEBlcW8s13LMBSNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BJ1zu5P/JDsDPc2Y2Hm15uOEHbEi4X1Tdgtetq/AJW8=;
	b=qzREWGmsrxQDO2sFfBs4exreM0mRKTC/vscSFPFpv2ah11sttH21ZFB/yUj/zvoCNdFy
	 2255eCiDYm5X4bY9b0J/F3w7cN239mIvjYRDo/mDNc8/rIn+wqa5dRT2JU1VfoXfz2nU1
	 G3Y7wHJd44aHhblr/tCWmcQ0Q/WtlUmZaXnXQyhkDR47db13QvtwOuS93fGvVwwydCm4Y
	 yg1uvApL/PPTJg6PKmon8mwc14yI6gv7me4UvDvkn8U7T76HtnsdQpptg1wxHGoo9VmHX
	 KWeUENwZcIM5U9u57MHP/ITblxjIJIQ/s+fz9bjS9nRhjQ3zoKR5wEkmdOtQGtKEPnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KySOHlF/";
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F364606A324
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 01:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F364606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KySOHlF/
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ea2c058e67so304181b6e.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 17:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470601; x=1798075401; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJ1zu5P/JDsDPc2Y2Hm15uOEHbEi4X1Tdgtetq/AJW8=;
        b=KySOHlF/yF4SK/LPo05cCsuckpq6T8fjpeOOR3xzfttqWYEu5dzNAjNF5/nX82ebwc
         VQxUyLQchZvYf9Hhtvb0Ivo2MU9o1SN6isWOpog3iPRkTJClIpY28U84xFu3nOL0aKmO
         j1THFJyr03GISIfhWSdRxtAKxfz13jzLtY6nHcUXVgDcPyZWSSVa8EmJVaesWdI7zG12
         np/EPqCEJVEz90EZog9f7W5itHzPf9ROTCyT39zHuwwJC2jcGOOHq/E/bbjafvxHbA6R
         e4N22JKCIN4Zy7kcRmuJ+M/L3xTDTJ+dWtO60kvxGS3FzWPq4HxFFd0NzDxzlj5p8ysI
         CxqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470601; x=1798075401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJ1zu5P/JDsDPc2Y2Hm15uOEHbEi4X1Tdgtetq/AJW8=;
        b=UwwcG/HF0he4h0JM253dt7ZNsD3iUI7RN6cP1BWSkOYpPxxqlmzQ9UYo2vx6atd/50
         cL5UUJqOI78LGEJD3FKj/739aKdxFNiAi7XzYYHm+KVSI4JL8+ycHcNwsinqrRrfcoL3
         48gauMJNudatRILK/s5gmR011bcOQ3tewOqxz2x5g+BpF1ZvkjGHMMryIM9JSPG7nSs5
         Exi8C53BYgIyd5t7gc+OkWxmYLvxTm2RZYPyut27FCHn/jG5CcxWGsts0gG+0gERMrZ3
         jZAlU3Div+XkDZdXrhhUlauPqYEwZOIB46kdwzPm0Rqqt/6YpovX14eSDfA2AxOUMPsN
         RJGA==
X-Forwarded-Encrypted: i=1; AL+hErG9jIkCkDPYlmu4t7xhep5Uh8IQD3ARFkyHtG2TOK5Ub9OFRGOhLpeMEGB/5gJLYj/WNGpHHiKeXVp/fKleHzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhP+Xm0dWrD03uK+OQY7jnIe99wmjT7BkrjARByCXqHh9LV80a
	HkZ4SYnd7naLi1/bqoFe8jOEABOieWwQ3RpCQnA+u/E0BFZeFA67pUhq5Z9nGflmMLD3hRVY42x
	m0ASh4g==
X-Received: from iofr14.prod.google.com ([2002:a05:6602:434e:b0:9eb:7456:2e0d])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:3195:b0:56a:608:c445
 with SMTP id 5614622812f47-58271c202b4mr171038b6e.51.1797470600408; Wed, 16
 Dec 2026 17:23:20 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:04 +0000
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
Message-ID: <20261217012307.1618576-2-avagin@google.com>
Subject: [PATCH 1/3] selftests/mm: find the VMA containing an address in __get_smap_entry()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

softdirty_supported() maps a test page and looks up its VmFlags in
/proc/self/smaps.

The test page can be merged with an adjacent compatible VMA.
__get_smap_entry() only matches VMAs that start at the given address, so
it fails to find the entry for a merged VMA and the test aborts with
"No VmFlags for ADDR".

Rework __get_smap_entry() to parse the range of each VMA and to look up
the field in the VMA that contains the given address. While at it,
stop the search at the end of that VMA, so that a field of the next VMA
is never returned.

Fixes: 0389c305ef56 ("selftests/mm: skip soft-dirty tests when CONFIG_MEM_SOFT_DIRTY is disabled")
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/vm_util.c | 53 ++++++++++++++++++----------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..0c9bfad487f8 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -316,37 +316,52 @@ int gather_folio_orders(char *vaddr_start, size_t len,
 	return 0;
 }
 
+/*
+ * Look up the value of the @pattern field of the VMA that contains @addr in
+ * /proc/self/smaps. @addr doesn't have to be the start of the VMA.
+ */
 char *__get_smap_entry(void *addr, const char *pattern, char *buf, size_t len)
 {
-	int ret;
-	FILE *fp;
+	unsigned long start, end;
+	bool skip_rest = false;
+	bool in_vma = false;
 	char *entry = NULL;
-	char addr_pattern[MAX_LINE_LENGTH];
-
-	ret = snprintf(addr_pattern, MAX_LINE_LENGTH, "%08lx-",
-		       (unsigned long) addr);
-	if (ret >= MAX_LINE_LENGTH)
-		ksft_exit_fail_msg("%s: Pattern is too long\n", __func__);
+	char perms[5];
+	FILE *fp;
 
 	fp = fopen(SMAP_FILE_PATH, "r");
 	if (!fp)
 		ksft_exit_fail_msg("%s: Failed to open file %s\n", __func__, SMAP_FILE_PATH);
 
-	if (!check_for_pattern(fp, addr_pattern, buf, len))
-		goto err_out;
+	while (fgets(buf, len, fp)) {
+		char *nl = strchr(buf, '\n');
 
-	/* Fetch the pattern in the same block */
-	if (!check_for_pattern(fp, pattern, buf, len))
-		goto err_out;
+		if (skip_rest) {
+			skip_rest = !nl;
+			continue;
+		}
+		skip_rest = !nl;
 
-	/* Trim trailing newline */
-	entry = strchr(buf, '\n');
-	if (entry)
-		*entry = '\0';
+		/* Each VMA block starts with a "start-end perms ..." line. */
+		if (sscanf(buf, "%lx-%lx %4s", &start, &end, perms) == 3) {
+			if (in_vma)
+				break;
+			in_vma = (unsigned long)addr >= start &&
+				 (unsigned long)addr < end;
+			continue;
+		}
 
-	entry = buf + strlen(pattern);
+		if (!in_vma || strncmp(buf, pattern, strlen(pattern)))
+			continue;
+
+		/* Trim trailing newline */
+		if (nl)
+			*nl = '\0';
+
+		entry = buf + strlen(pattern);
+		break;
+	}
 
-err_out:
 	fclose(fp);
 	return entry;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

