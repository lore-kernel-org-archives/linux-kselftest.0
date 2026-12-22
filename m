Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950248;
	b=H8OKex1vP0Oipb/RRrNnm88Zf//AR3IQvjezGWAlFNbtSG5y5lV2O4J7TDnvqX4Enn4w
	 30vdr2NPsRwX1HtWdEY/TOiLeQRGI8PFNmGZhNrvqXidlfh4IPdMmoCAX0MbhdiMetBYd
	 atdUWBkFA8vQ2C3a4RezrJFtBbiE8MPapovmSTYtQJMqjQhgD/lsBxdyVs8yEfN1B+VIi
	 b3gFwzNudCJqotkqitz5iRsekI+YYH+VCxyMKaiJ4u/VWkXj54gcypRmEGhggwpszdPdh
	 e2vQMku7mhV/9BuiWZ0TJ0IFMloyDo9OVx4/ibewsYOhq4um3/OGyo6oCPAOE20GtDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eaejq0P9GaeNCH5/e7VnxywI2UdFciIJoK+kLu8xNKs=;
	b=ZVbTuiYVQBGi8gehA1DGjRBLQO98lw6zgsy8rjOj5eBqyjwjhbdaqkEYk6ramzVy8pXZ
	 GMA+Viy2s+l8PVUbVTlEHTTAs9g868hGuRHc1W8MOX9maUHL/uWzscTSfjFnLe7pbrcas
	 VEetnuKoojrImcvC3E1s/VPttuA6bg89EgdlK4/GrO/r5jThFlh4SYO2TMzaHrN1ZiW61
	 v14/U7dqkdbsp46OD2NQzeFblfD5/4FVCQBY1XNCw+icb0GKppwZJur4Rsgl5+39pm2p4
	 awWorUL0lTxQdVwDJoWhJDCrluwZI0V3O0WOuDV79yu0BRz/GBKtMk9wxGHH9zrOQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IoZC4NUz;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B346B606A333
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 14:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B346B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IoZC4NUz
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d03109f4cso782050eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 06:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950247; x=1798555047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaejq0P9GaeNCH5/e7VnxywI2UdFciIJoK+kLu8xNKs=;
        b=IoZC4NUzJzIHq5lX5WS8mRAiVPomfA3w1ne0UlZCEIiJuZuokzmW9o19FVgRShct/H
         xfc/ipKUvFJVYC7KuwT9IBj8OauNpubwqjboh5sAtpeSVs92aDmAPfJJCeeHXpHLlQFC
         3xeZCfb3SGpkNuDleaxX5WeqHEsnt409ZZn+n/E9ILJDvk+OJ0j2oW1JGkyiF8tg7TR2
         N8vb4I56oC+cgHXII3HXNMg9QgkhKhqUgj3Ub2d+31T+jRceMKR6Zhbl8eWxWvVNCT4p
         VBMrDZl2WnAbJaLGKt0598GnyXQH9ecdvx64M/UzTeAlQF3Fl9lqvYChH3B6mZpWWHr1
         4EiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950247; x=1798555047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaejq0P9GaeNCH5/e7VnxywI2UdFciIJoK+kLu8xNKs=;
        b=l8Wlk2NOuhXD/VDcsnVi23eP/9Q08rLJ43ypE+pxHQumXKgaWPqNRKZY3CsoW28Urj
         TaBLNHBeRJRPEYkmnOO5WUcZgrXViAzyl4dC7asFd248/rG6RLeGSXPScRrT/HeHQxL1
         47Gd9FGUPo9seBw+xi2894IhLAXo24z/2fejCHtPalAc0S3XnkXv3F4q1j3vwenfDJxe
         y309lDZg7hvvp+SxKZxAxnOfj7xQFqDX63UHn/9Dc38wIL2c40eHlBIiFkKMmilueDyY
         M75YDfckrizBv3DjK3XuTZyr6+Akw6q+qXkwuQSq9b3IYmXh4GTfzf50neu8WFCsXqrn
         EGIQ==
X-Forwarded-Encrypted: i=1; AL+hErGJz6AVDPgwM5LKrASyPmpmiitTk1WpM+ABqgpinBDsciR1JHnd1AltasC6l5EO/G3TCAZoRGc7m33ptRt13NE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhwlxmSkek0M5H7bz/eeZB4RhfucTpBY0hhkcAB9lO2/3IviVk
	ASVL8jU2lqBn9/QhiYtk3QGiVw0D9HjzZleSEDstK6Gsc9WLW9/Suq0f
X-Gm-Gg: AZFdTZeGlYlWmh9i1YAMLyuVzurQJxR2cFlCbJHDUTVGtNi44VEqJe5HdMOahnDwN3e
	6c4ZjAVXCUG7KfoyjiCk+94G10QZugb4sHikpdOYn8d90+6IWYqvwihsg8PuVApvO9zPjWzV7Lx
	AJ+UY4c4n8QK9Z/puqj044h5Vh1b0yzTxz8PmPvNWc8kAUP6wC75rFIpCnaiq04h0U7bohyb21w
	NW2eEjn//9PxNQ8J0OSMqPYO+r4tpn2oEQ6e2l6TrIq8nKD9ghGctihhi/I7siB61GzpsXMhCw+
	6u65+XZzwF5a7hwurHtbcl1HUWPF2pyHMZzmHF36fst+Pi3Q8F1m/u09r9bpYSSZ5Vsx8/Dlk9B
	sXVP7f90moTongbKhEh732LdKUz4uj1CmJ3Kt4/YrMCU74xXKRGoiOAUxbI93AIpEUJzx496mm8
	Oik7DOOOYO8F4oSuFib6Wua90r8HEGEH4l7yZ2orPZaz534FLLbZSiy9u7C2AHIMJSK4fBsC+BV
	8AsKvJVWVRr2WaQEWueEVMzlALY7Pmsu75BTQnIyjfnO8vXt/fqBElatwrZuq76jPYH6HC+lBDD
	bfGcIp7F0zta3JD4iuKIbya4JltMjDBd561ZsJkEpNxsiZWdSWlgDXw1PqQ=
X-Received: by 2002:a05:7300:72c8:b0:386:688:7f25 with SMTP id 5a478bee46e88-38b182df476mr2971352eec.18.1797950246611;
        Tue, 22 Dec 2026 06:37:26 -0800 (PST)
Received: from tom-linux.semidrive.cc ([2407:cdc0:8303:1403::b7fb:32f8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm27590418eec.4.2026.12.22.06.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:37:26 -0800 (PST)
From: tom <tom.fw8687@gmail.com>
To: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Andy Whitcroft <apw@shadowen.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tom <tom.fw8687@gmail.com>
Subject: [PATCH 1/2] mm/hugetlb: fix reservation loss when UFFDIO_COPY races with mmap()
Date: Tue, 22 Dec 2026 22:36:47 +0800
Message-Id: <20261222143648.13115-2-tom.fw8687@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222143648.13115-1-tom.fw8687@gmail.com>
References: <20261222143648.13115-1-tom.fw8687@gmail.com>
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

A shared VM_NORESERVE hugetlb mapping has no reservation of its own.
When UFFDIO_COPY hits a missing page, alloc_hugetlb_folio() inserts the
index into the inode's resv_map without setting HPG_restore_reserve. If
copy_folio_from_user() then fails under the fault mutex,
restore_reserve_on_error() treats the entry as pre-existing and deletes
it, and free_huge_folio() does not touch resv_huge_pages.

hugetlb_reserve_pages() from a concurrent mmap(MAP_SHARED) of the same
file runs under inode_lock() and does not take the fault mutex. It can
lose its reservation for that index in two ways: region_chg() sees the
temporary entry and reserves nothing, or region_add_limited() finds
add < chg and releases the reservation. The deletion above then leaves
the new mapping with neither a folio nor a reservation for the index.
Once unreserved huge pages run out, faulting that index gets SIGBUS.

The -ENOENT fallback is the common way to reach this, so for shared
VM_NORESERVE mappings skip the real allocation in the first round. Go
straight to the temporary folio and let the caller copy outside the
locks. The resv_map is then never modified on this path.

Tested on aarch64 with 2 free hugepages using the reproducer added in
the next patch, 200000 iterations. Without this change it fails:

  # iteration 58: HugePages_Rsvd 0, expected 1
  not ok 1 hugetlb reservation kept across UFFDIO_COPY vs mmap race

With this change it passes in all iterations:

  # reservation kept in all 200000 iterations
  ok 1 hugetlb reservation kept across UFFDIO_COPY vs mmap race

Fixes: c37f9fb11c97 ("hugetlb: allow huge page mappings to be created without reservations")
Signed-off-by: tom <tom.fw8687@gmail.com>
---
 mm/hugetlb.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90f..8391d6061a31 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6664,6 +6664,31 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			goto out;
 		}
 
+		/*
+		 * A shared VM_NORESERVE mapping has no reservation of its own,
+		 * so alloc_hugetlb_folio() adds idx to the inode's resv_map
+		 * without setting HPG_restore_reserve.  hugetlb_reserve_pages()
+		 * from a concurrent mmap() on the same file does not take the
+		 * fault mutex, and may share that entry or have its own
+		 * reservation for idx released by region_add().  Undoing the
+		 * entry in restore_reserve_on_error() would then drop the
+		 * mmap()'s reservation.
+		 *
+		 * The -ENOENT fallback is the common way to hit this, so don't
+		 * allocate a real folio in the first round.  Go straight to the
+		 * temporary folio and let the caller copy outside the locks.
+		 */
+		if (vm_shared && (dst_vma->vm_flags & VM_NORESERVE)) {
+			folio = alloc_hugetlb_folio_vma(h, dst_vma, dst_addr);
+			if (!folio) {
+				ret = -ENOMEM;
+				goto out;
+			}
+			*foliop = folio;
+			ret = -ENOENT;
+			goto out;
+		}
+
 		folio = alloc_hugetlb_folio(dst_vma, dst_addr, false);
 		if (IS_ERR(folio)) {
 			ret = -ENOMEM;
-- 
2.34.1

