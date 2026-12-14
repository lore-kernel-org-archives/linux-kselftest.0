Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291129;
	b=LDHA938hr9ccDLKBMHf3Bqha3l2ovhSpZzj/4V2WORO0VqPb/0YxUOOPrUCDtfwB2rmi
	 TQse4GkSX95k49dzDEv+dh+BfMYSpt2JM5VuIJqEg5QvWfkpqv5ag0LCt5qUaTBkdZTck
	 z3gDgPUXZIck1E/do3DReRVxQYSRnxB7SjqdyRJDTmk3N1mVDmrWlf2rqteq0iW/DNzf0
	 O2TrdZsp2dAjCC3connFK7oOE8E/VFGVYqaYeByUAg4a3eYBqrDmu+1abqzrX3+Vw/33a
	 X5tYoiQ6XABgNavalSx1lHjSTz//kWQsar5bEl+cLLZ1eVwgdh+VCTKU90lMS2W4V4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5TyPFWOI9ILZP7baIt5X9Jhua0h4vHAbeZbY5TcGmjA=;
	b=RK7xXMcpBwLAD54HVRCh6Ee3yR2JQN2BoKGuHBuM+hhGRjbKqbWl6m4ltAE+7Tnm4mYY
	 SJxRpuQsTxYq0XeTQ1nwVWaZ/9DxK9tlA0JVJ6vrlfiCWprIAOG/PjaFkVSQex6JS2bW5
	 deE8mDwCJOlvE57eUA629cfqzMJVl0vYoi5JNoHz2YOw7NA3Z0Nw40LtBFmcvdVPCJEIF
	 9tTDIbsLXmKUVh42A/J4PmqAGYIPUNQkT5Oubftgp/LxC8UPEaheYvpeHFZbjwi3MghGN
	 U3XymjK4QncbqV868Yum+DYiLEYRjxxr6Pbq8VDeqfXXt2vJcqu1/PbDXbQfWdlYOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MGsA+VDx;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0BE606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MGsA+VDx
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-84c4dce8182so96540a34.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291128; x=1797895928; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5TyPFWOI9ILZP7baIt5X9Jhua0h4vHAbeZbY5TcGmjA=;
        b=MGsA+VDxnwTDufAEOgvjng9FW80GBHdveuAmemhw5MjWQu7wPJQ65ANMuA5E2vQODL
         wvP1pBHhyS/akwbx4IDp/wDAX7d6/ThInGQ6RB2ZfY+Zb64upc/pQFnDwfXLmnl5fNjt
         aCMjMgF1CPY7BEGtgrKSY79fyThtJjSWqjwnUPcMPL6XkGSc2rjVSnR89Oor2HkpuS7F
         b+NH2vMaYsXGKkHCvkqJxFEa4SSW5c+tgTAw6vaYDekam1dK1Ah4406gIqBVgX8lpwIn
         iL4EjIPnw9bNHCGl3lzjbwZc3/sN2BFhydSCwre+AVimTPHmJ985O0lTmsQljCnM2Wl8
         2kJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291128; x=1797895928;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TyPFWOI9ILZP7baIt5X9Jhua0h4vHAbeZbY5TcGmjA=;
        b=XSav5MsNTRM6XHiWxZCoAZJ7yRmk7p55BmPF3ECB9dtJo80CiZ2BvR5mFhNebVEwk5
         v0MjOb0QjvtCCvUQjIlRNsReH5MrK/IC/VC9V5Fey+ZhdGTU9WzPISd7+zRetF8GXQAd
         yPPN5/KlmdUsMzHgg6r5qPvn1PyF3oq3tXChWhprpDsmEF8xQm701Su7jHonqDwYCkSR
         L+Iqof3Vvg1E9WtPuoQi4gcXjRs3Bq/gA6FM+Scx9l9hIzIj85IVlCLz3VRXMxXGcWXW
         zh2W3GOo1uOiOSNpoh2nUfMeU8SzAR+VE8r4asQ2NrnH9C/xKVbg+etYk8J+/1wemRLy
         R7cA==
X-Forwarded-Encrypted: i=1; AL+hErF4ALFKKRo2TqIkV4z+8gU/ssv5vQLW3/bmCseLOzjnEv2ADERtdlHo8hFT4zdQAjCHJ34Afcdn6koR/zzqR0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pBWRoVVOEyAlTKmV79TQGt56zJFQTDXEZxyBK2MufvBaLptIm
	KSyslsdLul2l02aBV5SecKBCd/9+d4GaM+wjLUxr6BNGS9rPKnA9dCZlqU3GlTwW/DAtpOVXELO
	OjHJ/VQ==
X-Received: from ilmz6.prod.google.com ([2002:a92:da06:0:b0:552:f0ad:7d64])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:a756:10b0:716:caab:5347
 with SMTP id 006d021491bc7-71dfa2037a1mr190037eaf.75.1797291127800; Mon, 14
 Dec 2026 15:32:07 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:55 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233158.1683994-1-avagin@google.com>
Subject: [PATCH v2 0/3] selftests/mm: a few minor fixes in soft-dirty and
 mremap tests
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series fixes three issues in the mm selftests:

- __get_smap_entry() only matches VMAs that start at the given address,
  so softdirty_supported() can fail to find the VmFlags of its test page
  if the page is merged with an adjacent VMA.

- map_fixed_noreplace and mremap_test don't build with older glibc
  (MAP_FIXED_NOREPLACE needs 2.28 and MREMAP_DONTUNMAP needs 2.32).

- madv_populate's test_softdirty() fails when THP is enabled and
  transparent_hugepage/use_zero_page is 0.

Changes in v2:
- Reworked __get_smap_entry() to find the VMA containing the
  given address instead of avoiding VMA merging in
  softdirty_supported() (suggested by David Hildenbrand).

v1: https://lore.kernel.org/all/20261208234322.886919-1-avagin@google.com/

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org
Cc: linux-kselftest@vger.kernel.org

Andrei Vagin (3):
  selftests/mm: find the VMA containing an address in __get_smap_entry()
  selftests/mm: include linux/mman.h in map_fixed_noreplace and
    mremap_test
  selftests/mm: disable THP in madv_populate test_softdirty()

 tools/testing/selftests/mm/madv_populate.c    |  7 +++
 .../testing/selftests/mm/map_fixed_noreplace.c        |  1 +
 tools/testing/selftests/mm/mremap_test.c      |  1 +
 tools/testing/selftests/mm/vm_util.c          | 44 +++++++++++--------
 4 files changed, 34 insertions(+), 19 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog
