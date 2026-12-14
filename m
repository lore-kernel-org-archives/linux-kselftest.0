Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291130;
	b=rkNL/RRkQuPz+gsuNXI32dUQXcKlI5Fopd7Nn5LLipHchwQTcjCSbmSFmEEcxOA11DIL
	 NPN1kXArDOfZIzdZHpTOOQFwofQ5MYe8v9hL77S85QYHEfeIcbx3S/zBWlM7riUZ0+2Xb
	 m0oHbemFcBB+rwF8a02RLUsdXoSQuSK9QgGqiMRH2d2IEroi4wBY5dN4K6AxIG4cGJLma
	 SZNzuNQsr+DoWQd1KYaWIc5x5I1kwHIaX/dHlS65a1r1Af/5RtFWrvcdDa/waQPPmimXk
	 fTCFryjF6AtYBbFLp8V5ERR+fLM4PwpffBPt3vWGHl9hLNPQRmsejK2eEAKsg/4VZlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=z+u9qDX3cB9evjc30T0LMTjqSD/hRCj62pXzOJh6GN4=;
	b=XGcC0ouzYlvFh6CH2F5bMO6ipEhQyRhjDuJR7v31c2ZOZZuWbiLlcFwQCdwCSL9QvqaS
	 mJbnVPmjOBrMP9EjiyR1Bn8v6YnnqGyIMDAgGrTWhclAvl3WSBrTFXMKicI+0t1ocbJSn
	 Xw31rmklN6U2zflOzkLRNjqu9ZVVhRznegj44lHB2+tAyMUzglxKOjGVZCauCKgivVFg9
	 CMHymi+oxc5tJelMnOvUxlW9OIiBsB8Xwa3QY6kYw34L/QjpriqEB8H72BjLGDBVTC0zR
	 Lq7cmd1ydNuU4KbwUJ1KXY857lCCdtMue2YzeELssEtjOT+4XfTUKioofIANxkqPh8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XDv8ArDF;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8594606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8594606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XDv8ArDF
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8643f333126so79693a34.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291129; x=1797895929; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+u9qDX3cB9evjc30T0LMTjqSD/hRCj62pXzOJh6GN4=;
        b=XDv8ArDFFt5LYmMjjt/gNWFpeEDMHgo6Hy/3jXIfkvwFe1hxG/0ig7bwycSzBVRe+X
         ga3Oaa7TRqYjnQA0qmSeLgiH3K5/1u3paC3tKq02jEWinlq+eOlVc7TxhIS4NQEZ1BZQ
         VRLUUiBemN+iI9N2dmoQ3jUmMTEom+wVEFFA3+uDBNpd/HRT9OqmEfmzjybafcEekeRF
         ldAHcgHCjQARwQFrKXhG1p8D8atyGAJe97NOP9S0jJnODZjGjAFHPDZcMbR81Gih+0Ci
         kqioLIH63kxGEHfMlLnmlvnRSCQX7vWZHW5TB5FwSZWAm1RnQwzMcLt7DPSYHT8PisMs
         ppQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291129; x=1797895929;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+u9qDX3cB9evjc30T0LMTjqSD/hRCj62pXzOJh6GN4=;
        b=pR5mVAy9XYwj1YYHUarlELpTZtNmMwNfiYzhAyFWAAdHl6BdDQ6LIlSy2wpp5ltqqH
         AyMPPfwYQuG+ExN7CuL0wo9DqHxSdyCvdatke2sZ3WF7NNgwLSUtlIOyY4fgK0XZnEa2
         efpFN4j/0WeV1N9JQ9Zqv07+aa53Gqpn2H0HsxX9wYxW4mHe/VMNG/p2r8/BB1thFOQ3
         s1BTnpQTnUOHhkeImp6BdCBQ61tcPnFNWnYO3yMhTjLd+cup/+/JDevxknTaQFVn8ME8
         EwIh86a+YRBd8pmT5iKHeMmVNYLc+h+CS+IpMoeOjm+UWXv0cmoKhnJqBv/Ci7jY2TMN
         abxQ==
X-Forwarded-Encrypted: i=1; AL+hErEY0MA8ICBSpHt4gKvTDyaTPq1JlsePgQZj5nEDIbC3v+dbxMIwHEQgMUf8F8IYUti1vALKMglNj9fshve9owk=@vger.kernel.org
X-Gm-Message-State: APuU4Z++PNrJX2OvFs/OjJph718Qd2oFACr3QgejJi3nM/D5yMGPxeKP
	kQFx4kZ3EmojbDR3tB4ecD5TegKH5JhhMJGZ9Vg2TwB00+rN2yQmji+1kOhaTY3IoBP9Rp8B3yV
	zL9XaTg==
X-Received: from jafm13-n1.prod.google.com ([2002:a05:6638:8c4d:10b0:624:4cc5:bbac])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f032:b0:71c:602d:16fd
 with SMTP id 006d021491bc7-71dfa1a1e5dmr313864eaf.52.1797291128501; Mon, 14
 Dec 2026 15:32:08 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:56 +0000
In-Reply-To: <20261214233158.1683994-1-avagin@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233158.1683994-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233158.1683994-2-avagin@google.com>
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
 tools/testing/selftests/mm/vm_util.c | 44 ++++++++++++++++------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..1bf127058f2d 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -316,37 +316,43 @@ int gather_folio_orders(char *vaddr_start, size_t len,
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
+	bool in_vma = false;
 	char *entry = NULL;
-	char addr_pattern[MAX_LINE_LENGTH];
-
-	ret = snprintf(addr_pattern, MAX_LINE_LENGTH, "%08lx-",
-		       (unsigned long) addr);
-	if (ret >= MAX_LINE_LENGTH)
-		ksft_exit_fail_msg("%s: Pattern is too long\n", __func__);
+	FILE *fp;
 
 	fp = fopen(SMAP_FILE_PATH, "r");
 	if (!fp)
 		ksft_exit_fail_msg("%s: Failed to open file %s\n", __func__, SMAP_FILE_PATH);
 
-	if (!check_for_pattern(fp, addr_pattern, buf, len))
-		goto err_out;
+	while (fgets(buf, len, fp)) {
+		/* Each VMA block starts with a "start-end perms ..." line. */
+		if (sscanf(buf, "%lx-%lx ", &start, &end) == 2) {
+			if (in_vma)
+				break;
+			in_vma = (unsigned long)addr >= start &&
+				 (unsigned long)addr < end;
+			continue;
+		}
 
-	/* Fetch the pattern in the same block */
-	if (!check_for_pattern(fp, pattern, buf, len))
-		goto err_out;
+		if (!in_vma || strncmp(buf, pattern, strlen(pattern)))
+			continue;
 
-	/* Trim trailing newline */
-	entry = strchr(buf, '\n');
-	if (entry)
-		*entry = '\0';
+		/* Trim trailing newline */
+		entry = strchr(buf, '\n');
+		if (entry)
+			*entry = '\0';
 
-	entry = buf + strlen(pattern);
+		entry = buf + strlen(pattern);
+		break;
+	}
 
-err_out:
 	fclose(fp);
 	return entry;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

