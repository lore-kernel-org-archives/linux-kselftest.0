Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273021;
	b=UYVzaf6yclvV2FGHAVZx9viRevIVj8yHcXjPtz+nPAOznxPWqUbapBkC5kUOIeq4csD6
	 VVVLdJiK3qUyaZLDwJobsxMAmc9XIcaCfqMFyIxxVfJy7DAplMSuO0VvafthC6uVPunQb
	 ZVxFJhfbRShf3Vupl9S59xbeclTFDcX6UWzbfbnOwwRCbo/eVB9N2kvdmSW69sEq0qob5
	 UqIpu1ebSuAqkCmhMi5vNKlz0IlnAW0iswbcMNUPQxfhxUcVr7PUG5+QixvN1KCE6kNGv
	 6xBBao/whS4MONIXOclj7pgKhChkSUFgmLQ/mAIvqIbKIiHvTTzsbrvTvdqygCgaIfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
	b=jSr1BnkPlhcr6ylSfwJk7eiQZGmHPMtss34A7vK8c2Ii/pZGiTSp9bth9uofCj/FiJ+x
	 SVHdtw7Q8tax6TD2gHoczlSLtFQlHtFFUA1MYn88XwvRIi2i3911pmN+WkFIisjMDTKoV
	 G+Sn4L5AAVIiMLLVV2reXt6/qiyRMv5EbJ+4WjYox2Se7mBaR1aERXEcco06b8xfLBVY5
	 PSSyTApBsKgJL36Div2dmiEwBnHFoB5pgOuGW+w1vFsCL9yF6m3wND26FplOjQbLQfrmR
	 2iVVoSwhovsQ/xhI+hZgIvid0xN3hNOkRBa6gGZrkJDMApIBa0m+obpJea9doOyxWsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j8mwQhxX;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADA2606A6AC
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADA2606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j8mwQhxX
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71c6895551aso970409eaf.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273020; x=1797877820; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
        b=j8mwQhxXMnUfSBod9/T69M6Io6Q+DojAR2Y4qwb4IurgZcooVYobCZOk7M40F04riG
         gT4tud6zwNyGNm1OFRSqsCS25A0pPOaMdJg41oMNToMnamL/Tc5RkiVRjch8SSGlXwyF
         VTZbal1ygGuNVR3xx7oWANFy/kmG5OI4rBWMtoz+NKlvVf+2bBlGW0qp+0fmDgnSNGJK
         JKmQZmwIlOTEDEKGYy4S0ddTxbdr6y+cTN1tZiQK/ppBBloT5jvDA36OhSgkq7gNVv96
         jHnkUKjN9RemYIIiiVLET7uUP55r+5DngVHIBT5LklP0XoWJQWCiFgilAKlUqOyBX8Xg
         CyCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273020; x=1797877820;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
        b=23hOClzfUpPXsMr2BfXn7hKIo9PNdxP/LcHeuWwESnreKniata6/hJ+USLuF6O4qbH
         TXVn/S/JdPHPp/kl6RH5aRuygPP6+xtvS7fA6SphRXkG7tlrBm34WCSwlS2YYG5o3Dwe
         Cz6i7f2TMTgyORUUkV6fHRxFoLXki43GSvZ4Y1EnAt7KczxPBo53RnpS9xMlaS21UZ3f
         ecly7GfSI8UOoA29WvE3LStxjNYF/VGjTaFruoKrRkellxBpzcPq8pjNhHgrig4w6d+S
         P+qn6FQNyBbcIAu9kK3gxS2JNS7Sz+BBwICR10OYd4h+/BtndVYFCTEylBZcakwEKBVF
         Itxw==
X-Forwarded-Encrypted: i=1; AL+hErHv3q8R1gI+3jSqy4boAp2IsXz6MLqcUIZCyWtW83Pk9WFqAOBzCaW/bP5PXftiURJwtuJCQYVmaOn8IVs9yZE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tPSqi2PoL9CDIlCeKVs5ysH9gCCt2Z+nZlYwbaxpeZYapleHL
	rjt1vp7hIOMsF4HqcGhBHwMmoN0pe1RCW/o+PO4wHYFFx0Z1odIF5nbQAlO+LQ0OIj44TqW2Xra
	Dloz9w9efakcuYQ==
X-Received: from iong16.prod.google.com ([2002:a5d:8c90:0:b0:9b6:e72f:c47b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:6ae1:b0:71b:7a3f:4afb with SMTP id 006d021491bc7-71c623f6943mr6488548eaf.71.1797273020234;
 Mon, 14 Dec 2026 10:30:20 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:22 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-4-dmatlack@google.com>
Subject: [PATCH v2 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Build the objects of the test programs in $(OUTPUT), next to the
programs, rather than in the source directory.

The programs depend on %.o, which is relative to the source directory,
so make builds the objects there with its implicit rule even when
building with O= or OUTPUT=. Make the programs depend on
$(OUTPUT)/%.o instead, and add an explicit rule for it that also
creates the object's directory, so that programs can live in
subdirectories.

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/Makefile | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 634211c66652..31517a07f531 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -23,7 +23,11 @@ TEST_DEP_FILES := $(patsubst %.o, %.d, $(LIBLIVEUPDATE_O))
 TEST_DEP_FILES += $(patsubst %.o, %.d, $(TEST_O))
 -include $(TEST_DEP_FILES)
 
-$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: %.o $(LIBLIVEUPDATE_O)
+$(TEST_O): $(OUTPUT)/%.o: %.c
+	$(Q)mkdir -p $(@D)
+	$(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c $< -o $@
+
+$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLIVEUPDATE_O)
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
-- 
2.56.1.987.g2ec0ab4260-goog

