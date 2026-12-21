Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894896;
	b=YhcqaFaZ41MvM9fGyBvpmHtSkvHRjd0XMYGwrhrmzUWKYzDpuWoe7Qfrf1JTznzPv6r8
	 GXdSC1QIQrKe68RhC15d6S8tEtkGT+obMbLp2RwnmE8oyZYuaECgBjBEDcHln3vUMhkQ7
	 qr2xMuS9AjaxOK4VsTUF9UAeoUnxQ3Lpb4noVGKox5Cbubzjvby/epaMBLJN86gTeE3Td
	 T6LQbtJubrc0zb3ZtKVPBZMwACPtjNryT2e0lpKCHFYzGpg9PmhMwlrx251z7uqIeWQ5f
	 ezHY0oHnZXN+SFSADb/7ds5/1f17At+cKZt363yXJki1SYovQqoCFMLS0YL7s8pIGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1ozZDTn0mp1nNZD6tiWsmoxqLO12rC7UdbcfB+C+zts=;
	b=X4Svy9bljWD4hzghBbd/3dFrCyzdESU1SuPjlfgfu89G0Gqifrb/AZSv15paofLnwkH6
	 6ulSXQ6UivDRuuZ9CxurVKj2+Dqrva8b0AcRti/DwqxjA+BFUJRLVDIyAdrnfMDZxo4kN
	 av7hxFTJdYFDsleFjMmrD0frKH7HaRuBofVCjLLFrSd9D/kGA2uPIdtcHLKBL9an+d1B+
	 GNV5rbIXRayWQx5seVyvw7lrTL1eEu1H6aMK0wzBtLlZOAgIwvJMjznP/YjT3By/sHNqj
	 vI0Ep9xK3xTMLfPfyaozNwwiRMO1/MQIT2Y6wIDOkOp+Qyd+zBCSL+ie4cWHsejJ//g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2Xy7Znk;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930A2606A333
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 23:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930A2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2Xy7Znk
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1c00498b961so359298c88.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 15:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894895; x=1798499695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ozZDTn0mp1nNZD6tiWsmoxqLO12rC7UdbcfB+C+zts=;
        b=U2Xy7ZnkHQVFH7U3r1ZzPybNiO1cytJ83EtmvK1Er9ShUaRNIprlL/OGrteegSHJ6a
         pq813QEEXW5Yd7IZbxUl1tw/pytaQKv7ASiG7CQm1n/Z4IDxMaFL3/gsb8RrRHZN+fNH
         Ylub3eSQdrWEp3ZJWXgG9gnnohGmM75c2tF/7suFCUzlkt4cFnhYlGAenGx1yIgrbz/l
         +ZLsS+eZBOJAQ/aYXsEU+0hQei3R8aXlxBd0u5kElNS4Vc4U3iKAb+bRphKQLWk/gzu6
         vq375MDu76xE6dJm2q6XlCYs3Vx0zj+SaRNYkukQj2/AkQHPTqJyYKFt7pm6pR2ttMAn
         MVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894895; x=1798499695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ozZDTn0mp1nNZD6tiWsmoxqLO12rC7UdbcfB+C+zts=;
        b=Mf+XK/7IGi5DMq7g4wxQ9qqpmfO9+xaIVB6+Ybdx+bGs6r38bF6MYotrrgQm2Mhs2U
         uLaxRWRJuA4dctonoiXmz3wnjC3n4zS82hfYqj71m7qQMjbqy8eyYFk4NWHETsTynRvD
         l1onFEn3Jskaxs+rFrC6YzvpHZS8qB8qR4dsQmkbaKUDwlFM3ubSuD+BVaNTmR5DoXr6
         kGHmMgUaPZIA0KJDot/4wu4nLZENmsx3AbI3v0J/JczxnIOBOtg8uQz/0/pdjQiJ2LzZ
         GpX5Yx+pX7WA6a8VeWMHHcRcxirRm6Ggrm+aLudbKzMO/i13fKzPAviGbhyhIhtJaGYv
         jXrw==
X-Forwarded-Encrypted: i=1; AL+hErGf1yJnBaU3Th2ZP53i5+XREBP/o7LUPzar88+47fTYKzOeCALOSsWq7x1OY1qUjRrMmsUzKlpr3sWGEsg0Bvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUWxHi0l2ByA5NkL74LaUiLswrYLgUu4wyjXLWmcymnszpGxbx
	KF6nFwJqq1zick7/leMIMBtAY539w3C2eko437F8ojDlyc5jVycrrdnr
X-Gm-Gg: AZFdTZeKqV0UgM1usmGT1fKG11ytnKRS8kAbkWpYZj0ukNSQ5yYTgY73QS18s4ifafi
	5QNiUCX1qKIC2/hJiFSy3B1SvprmQZlCXFFF8ty77xEjxS+SxS/dCRy6teOFpb/TwXLHTPvvXqz
	HsMjK2aDbD3nVpURwv4t/zhYSPXH0eeBB7vSayyDuLwFFSU5qUgeZP5ndNKYcQeTSvZp6z/+gQq
	HYeWfJKL6wPXYkkyFSlGWJqxuewoc0RJ/CONIlneiJ+f0J/o4l8P4lpb/wqCwSP/EDKo5iaZk2l
	ElLA059YXubQVV9tIGFlXIdV+See7RKLonaQYBlu6wKdm+SjtekyBH7aukKhwUErs7ErtGkl1PN
	e6j/AoO2/uObopspTyh9tHR6ZBGimPRscOd0aO9riBfFJf5JeG2zsAAy0fbAHTuaaps8NuxNKCC
	xZYYPdXrkDXLcZs86LZqgIN2CjwKwebuIWVKcowMnL0+GYhiNlsProJC0mIItry4lvWXhMd0uDv
	M8tbhmStE8W3h9mY5CY/nHc9H99Hils+6/N5jK5V1y3eFkzEJNV7kIWVmNoY16J5Zv4HPl1zmQo
	DdrayA6BLVspGulouBJ3XtMqPeN5VXjRjfjvibL08+Esq8g5Czjm+8lWzCAsXPezhn381n3ZQfp
	EpVMlWX5LDR+9qn3EwmUU6JuZ/38=
X-Received: by 2002:a05:701b:270e:b0:1b7:7a35:50b1 with SMTP id a92af1059eb24-1c9b94ddfbdmr112277c88.29.1797894894457;
        Mon, 21 Dec 2026 15:14:54 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm26716024c88.12.2026.12.21.15.14.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:14:53 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 0/2] iommufd: Do not dirty-track DMABUF areas
Date: Tue, 22 Dec 2026 07:14:41 +0800
Message-Id: <20261221231443.24389-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

IOMMUFD dirty tracking can race with DMABUF revocation and read a
freed page-table page. Reject IOMMU_HWPT_GET_DIRTY_BITMAP queries
covering DMABUF areas with -EINVAL instead of walking them, and skip
DMABUF areas during IOMMU_HWPT_SET_DIRTY_TRACKING enable so mixed RAM
and DMABUF IOASes can still enable dirty tracking for their RAM
mappings.

Changes in v2:
- Per Jason Gunthorpe's review on v1, return -EINVAL from
  __iommu_read_and_clear_dirty() on DMABUF areas instead of silently
  continuing.
- Keep skipping DMABUF areas in iopt_clear_dirty_data() so dirty
  tracking can still be enabled on a mixed RAM/DMABUF IOAS.
- Update patch 2's selftest to expect EINVAL on DMABUF bitmap queries
  while keeping RAM tracking and re-enable checks.
- v1: https://lore.kernel.org/r/20261221163702.61407-1-fanjingbo1@gmail.com

Patch 1 targets for-rc; older stable backports prior to v7.3.5 also
need commit a6ec38d74c08 ("iommufd/iova_bitmap: Fail GET_DIRTY_BITMAP
when a bitmap page cannot be pinned") to propagate the return value
of iova_bitmap_for_each(). Patch 2 adds a sequential regression test
and can follow patch 1 in for-rc or wait for for-next.

On next-20261217 (4ec6bc80cce1) under QEMU/KVM, the new test failed
without patch 1 and passed with it in all three mock domain variants;
the no-domain variant skips as expected. With both patches, iommufd
had 244 passes, 6 skips, and 0 failures, and all 8 iommufd_fail_nth
tests passed. Physical VFIO PCI devices and Arm IOMMUs were not
tested.

I found this race during AI-assisted review of IOMMUFD dirty
tracking and used AI tools to draft and review the fix, the selftest,
and the patch descriptions.

The concurrent verification test and KASAN logs were sent privately
with v1.

Jingbo Fan (2):
  iommufd: Do not dirty-track DMABUF areas
  iommufd/selftest: Test DMABUF dirty tracking

 drivers/iommu/iommufd/io_pagetable.c    |   9 +-
 tools/testing/selftests/iommu/iommufd.c | 117 ++++++++++++++++++++++++
 2 files changed, 125 insertions(+), 1 deletion(-)


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.53.0

