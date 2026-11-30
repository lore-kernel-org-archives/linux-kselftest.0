Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060404;
	b=Q9aZepRMM91ruUQAm9LxfdEHYNoLVaEm2czBLaIRgB4wXreDQjJ8kNMVHjOOq9vZNRz4
	 wZ8iFUnpXR/bheiSni8Msu/viWhFxH6a9xmRLGhBwsl0RMDDss4hCxSPudyVKfp7l6uqT
	 8ymmtaa2N9eFf8dLvm8Rv+eJT/HdVCYONCrlwpJY4mpWUjvhp5zjGt0dcksSKRMcAXItl
	 96bpWIXui9727F4h8ZM4slIsu1aol6h19EhtQp4spO2OWKZzRaT7eJdEAcunMUKLxaWfW
	 Q6zXU3X7TaMdlh2gwTi9A7SVfJseOEWFwiIYnlflOuta87E7c85lh++EoJArbDB4a0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h8L4jR1TJz5C3sqUScklV8VY/z0LvNlBnaN7cCh6T6g=;
	b=mSGVDiZS3zDiwd47pAtvCrWruE4A9q5NYscufUfjlV+bwI9yr2XyAY+4jdgC0JvE7Plh
	 4+rlkKKUNcX6XhZdFKzY95df1YBahzolo8+ok3U5lb9LhUHvkGFMrLHoSS71W3eqKri1x
	 bu4PZ+QO35aW7N8bw2HTSk4V/aziGDuKsMgBe2oHItrdfceo9lr3WFT69CCR/NKZYWuvH
	 zMRpWK7iO7/cfc6q2rT07NwhXNKXRgkoxF7e2EnibtGGhT3ILSN+ECr/4eJdHzjItNgrk
	 sZ4YdQjHv46IfoME4i/9mkoNZknVnZR69MFTge1bRhQmncCDgAIp6PwaG+vVLmS6TJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDnSVLku;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C2C606A32D
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 17:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C2C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDnSVLku
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9496577d4c4so1226188885a.1
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 09:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060403; x=1796665203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h8L4jR1TJz5C3sqUScklV8VY/z0LvNlBnaN7cCh6T6g=;
        b=uDnSVLkuc8If232M1qMk5xo57cNxsveeE9BnwiKKPywIpDmsFk4w1pfJ61x+CNIZ3N
         QnkRwVWDuFQtyldJr5h623WBAsC5gU+UW4UBysMNfbhSubAO04mFsKr/bpMhuJn10AMq
         rstHlxkwt6+99TeUcC3AG2KTuvc7HtkkUDcZ1xwyPoR9/u4wcKf+iXdTub2m75MdBm8N
         qtjkwiCakITkJpLaPrigExuI1X3nQBPbxHTnV6bcRTOgL5lAuFPVh5fKG8gk7xkTm71p
         egasr62EQkfXFsmJ4eFFOyCPrBzJu3blGLAxfggGUSWOmN9ioeeE/J1tzECsWl64hvbm
         NiAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060403; x=1796665203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h8L4jR1TJz5C3sqUScklV8VY/z0LvNlBnaN7cCh6T6g=;
        b=jM33Jm/3V9BMBpX9ANgKJTVeu+Z0hj9uWIAuYfpWskPpvJuPzEFFWuG4k70G4s5mfC
         +KEbHwk3ySbUpByyKibpfrlLroFyzpc8nu6Vxq+kKokbW9NJyR7E+8BqMfmhGDv/nBwL
         r1ZvJQ8PlB0MQlNb6MvxTJlXPczschbP06Q1edtwLkLnwxb7Dyba/9fL1Zj9PTKiDRo7
         PX+ffC80+gRSs0c8Jol4h9H2Lgzz2Nh4dUeOsP2ZonupUBAArOchO0XzYbvySYr7P3JI
         beJ7GdyodHAZg0SZNshh0aCJehMOKkjpUYNOwRFANpcFdrFoyi0iL39xR8aZMZqZxeNy
         eEnA==
X-Forwarded-Encrypted: i=1; AL+hErHdo7B9oeOROVM26SK7N1PFCJHzxw3vXNv8x5z85IXUZCZDshd+IC4vZ4lA1JwA9pMvuJexYwGh8ysazP0hYBE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4QW4HQoG1aIwxu8a0fAOF+nAJhwbDctc2K+dZ0SVTEdCLYGE0
	+wEMgKrKmGIKVYTPSw1AzMxM/jM0Go0qhsFa1Tw9LQgguthT/2JnIbBS
X-Gm-Gg: AZFdTZeaiptcBh9uUcpGy+r5R9ZKrwUJDo3Xkl+y1W4N8yJaGYJ+88pQ5ATAvuG26lj
	rWDpSiORFb60IiT8aFDBOrm44mxvU8RPng+AkTpiNcKdnMNYqlDFa+whcu29tGJ2sSoa+alOC+H
	FmI5EfG2Dqbu7+sTPKVLkLvKkowQw1qxNyRGtMUR7zFsd8SEYWkhxpUMbdpsH5P6GqMh/W3nCz7
	9mxKEoACGsU7hNN/kSY6HhmSv+mENZV954bv7lcn50ySuZ2qTa7ijep2MWDy5BoZNt0qffysl4o
	W/Y6dPF58ln+D22AE4rUnTOQDpbKRyDefL6CwOzTqk8kZWRZOdIXzA8DSPD9eFrWMBuZYfXadvl
	Fgm3gehwDU+82CrHZNorws+AwANujLPPBeGIA1671RK83kWuGWi+35Ezm8YKIBtF8lAm75wgxTK
	msukKW2Cg0WdeECNcqdg7Oo5U4XWKip1+lM2xNvj+nYMwvD6cdV6jSYpRyjKeTyF5DJx1tqWYgm
	1Ktrj2txCIBoStFEDqFS85nm+th0EIAIBS4AbMGfdCJKH6dj5/n/gy4WPhXavKX6pVQRklaaUNT
	B3ogwfRC6TYIJaomdETKsW+HJtnHoCeguMEtliDgzC910qM/cX8SEsWOYVqNC3bY4KbTYjweQuI
	CqtwD
X-Received: by 2002:a05:620a:199d:b0:93e:7ddb:4ee1 with SMTP id af79cd13be357-949baa03cf9mr5857862085a.31.1796060402934;
        Mon, 30 Nov 2026 09:40:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0189dbcesm1551811485a.13.2026.11.30.09.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:40:02 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Mon, 30 Nov 2026 20:39:50 +0300
Message-ID: <20261130173950.41003-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130173950.41003-1-ndokutovich@gmail.com>
References: <20261130173950.41003-1-ndokutovich@gmail.com>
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
index 31c06c72203f..ffb25b250d2f 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0

