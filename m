Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019324;
	b=0N6wt52PDXGCq8vmXx1TS6kjXQ6Kxgvf7fbr5XBK4+gERs8v2qgxQ8WM+JDa+B8GbywK
	 emFbPlyQrG0hhPP2RihuzAsPheIRYk+HFliI4ao5AQ2ehk5f7IyFOE/FI56PXodlirZiX
	 ASEnVbR4m3xQPeXYCh0b3lt4psdjcKEAQZWFhfCaBnmokGz5v/DiXVAFV9++SHg0nw+F0
	 C9VQjiBLxdnQzffJ8prZIjxIs/2231PL86ywgtE+8oIy8w8dpndJCAQcvZDmI/GZYnPAB
	 edAm0aoF9FhBeX+dNq5UkNkwPXrxkywPc05T5+x0wz0rrGyn5sfBv5bH0+GTXNAIH/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019324;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=tdJKaI9pwid6nyyvYiej1vWksE3uox8ZOi/DcQWXfb4=;
	b=YzTyYcl7ffWp/B4mKFsZ/uu+0P/wuQ8SMmrwPp8Fg9AFPZLHDUBqtu3rIPpn3qE3p6Cl
	 LUC5ppq9MPtSkjV+7ws+wiNRzQIjSv6f/XV1XgcMzdbeD0A0i8315qR4z9Hc/3Y5VMETE
	 l2e8ssYif4VQsKYAy5XY9q5M+Abtc76RQsZ3bWsaBwBf4tm7GmBRANb6ClU2iuHh8yNI6
	 ggY8ELycvA7v5Psm3jgJ/BliCMBdEqYXm7Q0cMl5p0wVLNGzgYZHSfhOHYY/dk2y0I6Eh
	 U+Pmp8bO2oDOqGybo0oxfUa1GKXqPcbD6folucOl/qqJAUOiaFCZ5GIBofMc/FMDUiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=NyyW+XVf;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AE0606A329;
	Mon, 30 Nov 2026 06:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AE0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=NyyW+XVf
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=tdJKaI9pwid6nyyvYiej1vWksE3uox8ZOi/DcQWXfb4=;
	b=NyyW+XVfCL96yMfomk3tzQ9CRF10Fka6q4Z/lYNe00IScOsFT/mCJ6WzGAXqQEdTqXGVWuQW8
	fR9E7VwnSOtXyVHCUyryxZhhSYrvaRGQz9oMn51yigRjr48l8BH13LW6SyR1WltEy2PQP91GZR4
	gPoX1V+fJV4cgCopyrqxdHI=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jdDHb4R56zcZxm;
	Mon, 30 Nov 2026 14:14:03 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 0FDEF40579;
	Mon, 30 Nov 2026 14:15:18 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 14:15:17 +0800
Message-ID: <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
Date: Mon, 30 Nov 2026 14:15:16 +0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/13] resctrl: Introduce a framework for logical
 control IDs
To: Yunhui Cui <cuiyunhui@bytedance.com>, <tony.luck@intel.com>,
	<reinette.chatre@intel.com>, <ben.horgan@arm.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <babu.moger@amd.com>, <fustini@kernel.org>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <fenghuay@nvidia.com>,
	<shuah@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
	<linux-kselftest@vger.kernel.org>, <kunit-dev@googlegroups.com>,
	<linux-doc@vger.kernel.org>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/11/30 10:29, Yunhui Cui 写道:
> Some resource controllers can accept a wider request-ID namespace than
> the number of configuration entries they provide. Arm MPAM PARTID
> narrowing is one example: requests carry a PARTID, while an MSC maps it
> to a smaller internal PARTID table. A future RISC-V CBQRI backend is

We have been working on narrow partid  for a long time. Could you please
drop the patches related to MPAM narrow partid?

Link:
https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.com/


> expected to need a similar mapping from request RCIDs to controller-local
> entries. Resctrl currently uses one ID both to identify a control group
> and to select its hardware entry, so the smallest table limits the number
> of groups exposed to user space.
> 
> The framework uses a logical control ID in generic resctrl while each
> architecture selects a hardware entry according to its own model:
> 
>                          generic resctrl
>                         logical control ID
>                                 |
>              +------------------+------------------+
>              |                  |                  |
>             x86             arm64 MPAM       RISC-V CBQRI
>         direct index        MSC mapping     mapping (proposed)
>              |                  |                  |
>        hardware entry     internal PARTID    controller entry
> 
> Without controller-local request-ID mapping, the same request ID directly
> indexes every controller. If g1 configures only A and g2 only B, g1
> cannot select its private entry in A and B's root entry while g2 makes
> the opposite selection. Each group therefore consumes an entry in both
> controllers. Controller-local mapping makes these selections independent,
> so A needs entries only for the root group and g1 while B needs only the
> root group and g2.
> 
> This series gives control groups logical IDs. A new group initially
> selects the root policy and consumes no private entry on a narrowing
> controller. Its first explicit policy write allocates and programs an
> entry only on the affected controllers, then publishes the
> request-to-internal ID mapping. Controllers that have not been configured
> continue to follow the root policy. A same-value write still creates a
> private policy, so a later root update does not change it.
> 
> Entry reservation is completed before a multi-controller policy update
> and mapping changes are published only after the entries are programmed.
> Group removal maps requests back to the root entry before an internal
> entry or logical ID can be reused. CDP keeps separate data and code root
> entries so the default policies remain distinct.
> 
> Identity-mapped architectures retain their current behavior, and I/O
> allocation continues to address a hardware entry directly. The generic
> framework supports both direct-index and mapped controllers. The RISC-V
> backend itself is outside this series.
> 
> Base: next-20261127
> 
> Yunhui Cui (13):
>   resctrl: Introduce interfaces for logical control IDs
>   resctrl: Add prepare, commit and abort hooks for control updates
>   resctrl: Add a release hook before logical control ID reuse
>   arm_mpam: Record PARTID narrowing capacity per MSC
>   arm_mpam: Select PARTID narrowing per component
>   arm_mpam: Add an internal PARTID allocator
>   arm_mpam: Add request-to-internal PARTID mapping
>   arm_mpam: Apply PARTID narrowing to resctrl control groups
>   arm_mpam: Separate request and internal PARTID limits
>   arm_mpam: Map CDP data and code defaults separately
>   arm_mpam: Add kunit tests for PARTID narrowing
>   selftests/resctrl: Add a test for control ID allocation and reuse
>   docs/resctrl: Document logical control IDs and hardware entries
> 
>  Documentation/filesystems/resctrl.rst         |  88 ++
>  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
>  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++-
>  drivers/resctrl/mpam_internal.h               |  25 +-
>  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
>  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
>  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
>  fs/resctrl/ctrlmondata.c                      |  28 +-
>  fs/resctrl/rdtgroup.c                         |  18 +-
>  include/linux/resctrl.h                       |  17 +-
>  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
>  tools/testing/selftests/resctrl/resctrl.h     |   1 +
>  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
>  13 files changed, 2470 insertions(+), 62 deletions(-)
>  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
> 

