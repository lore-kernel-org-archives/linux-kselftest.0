Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291130;
	b=rO5DPaldM8Hl7LIBntH++z710ZXbGRiC93+VUf+ZuRTWsDeZN3N64nsZcN0VR835UsEU
	 M/jd7aZvW4JhC0pwOvphu4KPDGbBySdBUFRnniPhxLK36DLFmnhGj99O6Ffe/SWtHt6n8
	 Dt6Is8i0Pg/3thw/uhEoCTFx4KtYzkqc/AFM1soncgitpJkyv5Ag2/zfDCb0tugsqlXLE
	 34fbOiXaBZ3PRUZhE/Xl3RXsMnsD+x/a+s52KbgyqTTJNPFZrt546EXpF/CfVVruGRzSO
	 HWoPsdIbtFzrBtHZ169K1Dt8k/h+cALNtSu8h8Hf33dPPMJRwbw59Q6sut7Cya5wurA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nLXUNfLJ7NX2qRhK6ymfn6rsb+FSqsRMWKpHPjXf3sU=;
	b=4D5ncJLJ3SRMIvt4FnnvCACBq92JDRENBxr8j3vReUFhok/Bur72lPrCFYWAw7V0DT10
	 2xzdTesZ9eIum86So0fbx/1Cr3ByESKUCjH4gDyWhEs+50XQdAEy90gunA2LLiZ/9/uKK
	 gFZoMtN7D0uI3zQk5gSgJMhIxhxlvTExQ4X1x9Ts7a6xWbF1Lpha+BDKCo86IspGi2sXg
	 sPoSXfPbE0mCk52jkXdhsSO0CSH33h969yT4HHEPFcr7OmExWGTG/wWY/HcVXwa+ZJfmL
	 EiqVZVDfpsdJwHv9vVsR+edRzWk54fQe3LwUs3ZSFVBwxXVcwHK71F235ZHcJlPJL3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nzhvoDq8;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78468606A331
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78468606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nzhvoDq8
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71addb06a78so315932eaf.3
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291129; x=1797895929; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nLXUNfLJ7NX2qRhK6ymfn6rsb+FSqsRMWKpHPjXf3sU=;
        b=nzhvoDq8VGAoZLjNzKhEmz3by4setWC9e7rwe2GZVmKMGkocUZUoXTPIZHb+xtYzd+
         OT88I/Ce3pU3/bf/YmTEokWG8AKXkQJjhRc9e52IQIS06clkvmOYBFRY4sfjBwBOeX97
         ErfmeKatlDEhTVazpfAqCJ5o07Lbqg2pI0bckc+8GPbke3bnA/erzZGx4bKtzGc7eEOk
         yPdY0oIyAbML1PHveWq0kitTMddbpjon40vyPWZewtUXY0cp48CVrac6rbWbXAcJz3CH
         ZGHFws0o78OB2qiO+j4PtTipqa866iUifkfXwuNFghu7L3pMo/jzvLXa1bxzlbI0x3F0
         oOkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291129; x=1797895929;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLXUNfLJ7NX2qRhK6ymfn6rsb+FSqsRMWKpHPjXf3sU=;
        b=E+nlvdCMw9OZT+rByHL2SuUVwAmBzmjjSbu9FHashumq2v6X6jUBLvROY0q8iTwnFG
         ChHOYOG5j/QfE8fDCk3WgUqSbe43toWhUA+Yjlnihd85x25valEm0FUmm9mauot1QLdS
         I/3hOhSiYAYymO3ReukbnYAhbTNWpIhQ8LveGa4voAHakZicMPDKZg5yuT5TCUT7MMGB
         JYvJqBxsrjgOdTpH4f3z8wZ+WA1Ok7HRMTTC0+UAsokQRu2nUwApGLAc3T+kDa1vq9yO
         Z9lGZ3DQO7O6qYU2mzWEJJWLu6nUUWs9kQxmxL4ulvlY74wl0ZVyOdNvpl6rBPf5l/Hl
         D5Fw==
X-Forwarded-Encrypted: i=1; AL+hErH0geuJS7Lc+iiw6HzwYK1SzljcyKMRO3F6EDss4UH0S42xCF7o9S+DBF/PHAPcHWsLhM2AXhkYQy7vinM8vhQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+v60esNoVp3zT0j6CGm36Q+9K8uC74Ucf4YQe1zLoHVLXCEUng
	azMpEq+yJ3G78bEF7LpxxuKv8vIi9m4t9a7PHXnzrnGYt2zlhYdLyBMEbq9sQmIB79/0ly9zK7w
	/UxqMxA==
X-Received: from jajg17.prod.google.com ([2002:a02:c551:0:b0:624:50b2:7d52])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:88cf:20b0:71c:6017:a019
 with SMTP id 006d021491bc7-71dfa21a5e6mr186434eaf.82.1797291129291; Mon, 14
 Dec 2026 15:32:09 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:57 +0000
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
Message-ID: <20261214233158.1683994-3-avagin@google.com>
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
2.56.1.987.g2ec0ab4260-goog

