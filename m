Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291131;
	b=eP++4T/N/oJw/as1EXnB7H9LmQt9rGbNvWFTAO58M9Ur4HcHQnueAZ5oDO+ZcTQawKSW
	 BAaBBuSmOYHi75Ny5ljEMQ3/oqDlmYJqH7DB28HYDuNmQCEmJAYkAS41UgUomUS6YixEj
	 bDT7J72BYqRvEkC9pHtXZTo9a0ad02bwxxFbJxqxyiHcUTnU4FOCHOroqY6BynD06avfh
	 CiEU7DtjSrONjZQm8ibZTt1JQiEwReByfbvQnLZFU3WufBR3JicpkuFXLIqe1g8ajuP6k
	 4v+PWJZm1gn2oumjlDTTV8GppvuBd4hzHr+7MMbd5P9smlReOhkyqt9Ht3DJjg8NOtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
	b=Oqf/pOoaoiLrfrJVmc/Wrrphgd9Ms5sZ8LZqtf5hzEAW607oyAPZl64kI85MCgtt3nrd
	 VL/x5DF2cZ3MJ1Mb9l8lKShMNfN9TDTiwzbkSZleGvQ7sZAg/BOoTn/5NzjtYOMbpokqt
	 ifFxW3bg703dA4L/MJunO4bzYK5k4yeuj9gdVD+25Bt7EcSG2OuVvB2+OCAN7FPpepEvz
	 yzSknZXXOQGvOGD/Sg57azIAU8pVZprgefRz65y7ovXIDwWtO6vE/2F+nWYY9IP0lO/FR
	 25CJf9H5tm3ZY7qzShO5DfH6uVZUKmDBjTSTPZnaet12IejMbIubsGNpLvgtefV00gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LEQMP7S9;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33417606A33C
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33417606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LEQMP7S9
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ad7f06ab4so291468eaf.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291130; x=1797895930; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=LEQMP7S9kGt4UEryASGnK4JvoB81i/8lHN0WWzA59dSizffAfNgd2HnK+0YzUhctzi
         aFYhmDn0bzuNK0aetzctNBIhZTokFgRxAiWcdF6Yb0B4tW3maylYYRfTMog/CjPQ5Omq
         +31kgiRIDnrzisYlVz05wOnqZHQ65WtPfLkOifW0EdPi0iz+nrk2GPSpG6VdyW/SiUnh
         LYyDcyb2eYBd1P6g8Kj0JqumDW5ICrVmW2jz/pEfi/nK8Y2x6C7JDaVgC9pbobvUv+a2
         8vZbQwj6qn5Kmv5JKKnMrdOu4KwW8jDXeCIQ127R43V3MX2z25Dxj3YUAST3BRqjXeza
         aKFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291130; x=1797895930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=MgCxwve7X1S4VkRz0pPbql7tAXpEfHqR+ALvyriYQymoKQr/NpVn+qjOAqUFTfT+wf
         l/ZGP8gmHPso5GtS10g2jc0n8RVhCNmBV89phAx3kPWjRIbvkHcaM7iiEtZe8orMJur6
         s299XoxKAhjlNkA0OdgQuDZIRdoi0LPNLz9KWbGRFJlxNdXbcSUFOXNbn2vbNaftMxon
         k1iHMfXATEr4U+ZjFNIxny6FgeynDwHJyOpCM6lHV5Goy8lxrH7tYa0BIF6spQSGd7fi
         KqF0q+GyVijKcmt7ixSxhiCAfhR7KJlA6VNQsYbgLhKyIDd8LH30Rsi45rRtuxzs1PID
         CknQ==
X-Forwarded-Encrypted: i=1; AL+hErEkbRk7uYbMDs2VYGznN28WCgjldqltXYM3p28mIO7715GV6RIqsdkB+ppLNvj/BAPuAJHrI2DfysliQV4fbts=@vger.kernel.org
X-Gm-Message-State: APuU4Z9P84B39nZboRf2uTGHR9qJpeSwUrsydjp7jGGOjphAFuTf+nht
	ZrqPouUazU7tyHnPxTyh5efdOzV01TJ2InVDXdJHNCqo/ebvBsrdKR0KrrZKjI61GBj5pT9fhci
	/jua5RQ==
X-Received: from jabcf18.prod.google.com ([2002:a05:6638:15d2:b0:622:c8fe:5dad])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:2918:b0:71c:4c8c:ef0b
 with SMTP id 006d021491bc7-71c621cd7c5mr7589433eaf.1.1797291129985; Mon, 14
 Dec 2026 15:32:09 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:58 +0000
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
Message-ID: <20261214233158.1683994-4-avagin@google.com>
Subject: [PATCH 3/3] selftests/mm: disable THP in madv_populate test_softdirty()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

test_softdirty() expects a range to stay clean after MADV_POPULATE_READ.

With THP enabled and transparent_hugepage/use_zero_page set to 0, a read
fault on the range allocates a new PMD THP instead of mapping the huge
zero folio. The new PMD is mapped dirty, and on x86 pmd_mkdirty() also
sets the soft-dirty bit, so the test fails.

Disable THP for the test range with MADV_NOHUGEPAGE, so that
MADV_POPULATE_READ maps the shared zeropage.

Fixes: e5bfac53e310 ("selftests/vm: add test for MADV_POPULATE_(READ|WRITE)")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/madv_populate.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/mm/madv_populate.c b/tools/testing/selftests/mm/madv_populate.c
index 7fce5d0b622b..84b374cab70f 100644
--- a/tools/testing/selftests/mm/madv_populate.c
+++ b/tools/testing/selftests/mm/madv_populate.c
@@ -244,6 +244,13 @@ static void test_softdirty(void)
 	if (addr == MAP_FAILED)
 		ksft_exit_fail_msg("mmap failed\n");
 
+	/*
+	 * Disable THP, so that MADV_POPULATE_READ maps the shared zeropage
+	 * rather than allocating a writable, soft-dirty PMD THP when
+	 * /sys/kernel/mm/transparent_hugepage/use_zero_page is 0.
+	 */
+	madvise(addr, SIZE, MADV_NOHUGEPAGE);
+
 	/* Clear any softdirty bits. */
 	clear_softdirty();
 	ksft_test_result(range_is_not_softdirty(addr, SIZE),
-- 
2.56.1.987.g2ec0ab4260-goog

