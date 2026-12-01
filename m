Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142490;
	b=qKuAIQ88aBvwCVGwexfuSzwbnqSJpMsM/zSU6ejskKfq0jIRZZBSfP7mrCw2U5MrFfRp
	 CrjPIqcZjc73JLbEAQIXGD3GOHaFiQtFie0RcgqVggKtICbTgaAzN5SUEQUvLwSiGehtx
	 ep1feQ26lKMfp1QmRnbdN5iEU9AISOgxdUGccUeHqlxdUnD8vh6PL9Tr1N+qOkYuQnR1h
	 Aq6lB53WusKXWrjyoGU2mq+UHINvBgOC0ByJM998dzyW3+sLa7qC3ysM3FoiKivz/F7WZ
	 xDR94SWycKnDwxhDjXkrD4Pm2+TkQPl2SBrUcf0QMwc3GWpZbf+xJiYOD7bQfOB7EBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SrdmRQv6JKzbciEp8yXkAQBlIcVegs3FxZm+8KPOvxw=;
	b=jmzGGCUcLULpD/tmjR1IKbjYmO1Rm4xoQe5ApNwhLl5vzEFWDHLiXmbQIdkoFbHSikJk
	 seqKzDz1o0+w/NkfJZ110cOzu+Iq36eYSNH//bPe3p6rJFptKhozsVjWC9tmbxMhkqiiF
	 MGQwyd/jb35Ae2A6Ar1hAL3WO4OS/XWJ3MUbNNWvPHBFGeNctBaaKrjoA7a7SMzl5oNsp
	 vYBEppmGAG5zG+fvC1AaM/AeSiVJG6XsCa/lWqVuakS/BnC4H2AQrL9IcmtRs+W6bqHbq
	 vzyoiLE8ux84yZclM4hOujQJy2wf7s3PNoS0kRZdR7ISWBXsW4YjjxrW6P0lulkgqDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMYNFFZS;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8085D606A68E
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8085D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMYNFFZS
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91c1f548f87so152204226d6.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142484; x=1796747284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SrdmRQv6JKzbciEp8yXkAQBlIcVegs3FxZm+8KPOvxw=;
        b=XMYNFFZScWJhTW5IsZMY1IUNRV2EVb/xPEWnznYlFdYmnccdpl4M1mrixleFWjE4hE
         FHX9jgBAksQIfzPDYrzOTVw5jWFOM+kzYnAa78ooZoNp6nOmS7LWpktjV7FsYNN/hltU
         ytq46sOB2TdpeRUAkAwYSUUnFpaSBCydViFeHQVVOCpw4TGHDy0fkE1eQxKOMEibns7j
         7wdV+U/ODr3bjpKl7uaN6AkWJ1j41Yu8hk8BIIb9EFFnhtQEOK4K0rekIteLHq+4omaM
         e+BmViELwjeHoHpVAW8gI4jJt0Y5lqmsTNwwL9LnuTxOOXbzZpzX5Ji7kPuyiMKhgKOi
         cHhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142484; x=1796747284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SrdmRQv6JKzbciEp8yXkAQBlIcVegs3FxZm+8KPOvxw=;
        b=HWZiAwhx0Q2v4EjFBfirEddZ3H71lv7M/qCq3AwLIZp128ntPyJ5nyNL2GQLOwwgTA
         dZlhX0RbR9YjjQucWCgV+RoGZIV5xOkLMEuOuKjdaZOoUge4A5bFSaDjpmGB0dMZEQBF
         d+A45QkfTgq7NwgrgmPH8QrNplllCndWJI0GmSuD5aHSSummPtkd/PEXQcZauT5UzRZe
         c0GL9d6bzxn0wdoB1oMAeyD9mxX5YuzSk9kZ4MmGOv9DTlCUKMyt4KeuCUWAfEVwuLFC
         d+DXlpCwffle8zygsU+YAy9nE7NTRGep6MC6Ow8JMXiLrvHBYEQJelXWQ4EhBduywtr3
         csiw==
X-Forwarded-Encrypted: i=1; AL+hErGRFjRosCn5o6RKv782uTNH1YpEiEbrG9ky3RrKZ9PW7wbtwZ7IDZLv+nGL+LXoqi2ZekKPjlFq/ZBNSwra+24=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LFHrpUhLvbdA2uZaBzzTlYwO/FyivZ778gbHLovah9nP44LgT
	dyXze5yb8lgH3CVoGJIv3sQB2m2ltVguypUXYNMMQipnf5HkvhqS5kqe
X-Gm-Gg: AZFdTZex0m1EuPOGk7YQAw8MD2Kz5HJgwwjDNXy4Niagb0Alo1adW5/SyRK44A632pb
	kJQ9w1b8v2zBrQvNLFIFQLY/M4mJe5SxzNBiHQBItIUgVkfwHm+GClbS6bjEY+hCJCLAdSWSyuO
	d4ftXK5nvzKwaMyTUeQyjvpWBMcGDqlQZgRGtbWEJnubpW5Y3tAfT5b0mLg5gsR/z4LDOsxnx/U
	cY0cuef+Cgh2sH/XAjBVCYxbQxaKNDIwPJ2m4hj2+0GTwG3qYZk3ONEDySg7SepQrZIkXxWnp8m
	KiBtA5FUSwA5Sk2uCLkVjooz8VxkStG/yp7c9wpgsjguvKa8300nTFQz31Fm1jDDmDVY9550VTU
	nOeeffq3vcZEnJj4Vh3ZVMgrudkhuSllp4Ftge9CPK8Ra8NMiHnLoTIJbsFwEYHOhPgHWQg9OdY
	+16/aQYXQq1OXvtklt3I0Rv7ePG7ZNqEG6pFgZ25eY47G0gZ5ZuBoNFX+UAQYTt/LmA/ihIhWB+
	N2dB75k3ziqyo9s9zk6i9vm8Wd+tjpkLIKk/sYDwCkFIZfSi9G1ztyc9+z23dstdfIg6GNgPugm
	XXe4VBEknKmS4kU5fmJl1kbNdZOvURBo5iNskfAQn9DKSyIgHXig2OeFgU8rii519NSHY2sC6L7
	zv/uGFDYkfnX0RqcKlpdRozCfpQ==
X-Received: by 2002:a05:6214:85c4:20b0:921:1c48:d6b0 with SMTP id 6a1803df08f44-92134b13890mr499989856d6.31.1796142484341;
        Tue, 01 Dec 2026 08:28:04 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134796329sm324019446d6.2.2026.12.01.08.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:28:03 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 19:28:01 +0300
Message-ID: <20261201162801.42847-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201162600.42818-1-ndokutovich@gmail.com>
References: <20261201162600.42818-1-ndokutovich@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

test_prot_none() stores a unique value in every page of a PROT_NONE mapping
through /proc/self/mem, which is a forced write.  With the default
CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports

    not ok 5 ptrace write failed

instead of skipping.  Check the permission at the start of the test and
skip when it is denied.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..7ae51f3d2c32 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write got EIO (CONFIG_PROC_MEM_ALWAYS_FORCE)\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0

