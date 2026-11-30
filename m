Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040607;
	b=t7spafNiBl8rh2FU/6CwQbQrGOiTbGJFTHjAV3UI1/PN73HChSW+t8HYaaIcBuy3aibL
	 OqtGSLsWbuHYNcx29DtNUQw/o6DjbN7RWxvN//oaOaM73Z9DRAWeHZ6vRR1kel6S8YJPo
	 sudRmylznIMoYW8yLTWS7upyQMrX2EfUUp9WSbs6H1SjTncyETrkx6vxeDcjaLFSELe49
	 mVaN2xgwgG4TN5oauAeo+GfZSfdb/brsG03Bx+t+0XdDMH0+PJa1SJNa5R/f3KX0Dmpf8
	 ZWQO31VkmygbOpRTPvRo2mRGqeL/OHZlLwhLXixSE9AbsK5oKhMr7Ieo69BZOsEPssw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040607;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=PJPcvyG+opNEwxLmzP11dx9Bb0tcHo43mGChffTV4d4=;
	b=W0Aoos3dOqbBmjfkxn2wuWY4Jfib4Ql15IWuvEIoGGl+AuJn0FZAOj76nMIipf9QJImi
	 aKohWRGyfAvr2XYDImaX83baL6Y5WX915d6F884MShkCtPV+K2bqPqQiCCQyB2cncH0t2
	 My8PK71eDIg7GB72h/nw7Tgs9RV0cJBCRVr+K55VPyDglrWrsrV5ojRyd1PYpfIvNdoeR
	 Sn2rd7FM+6A+WFL7v5pGJQA7RTONoqRw5LWFNNKpr359/GpGj0tkxKwR9R1DDQJVV6wEc
	 0+ldcq7XXCC0FoXQlXw7y8e40Sd60ilURLkG/SY7lxM54AlqXaY7OlAgs7FzxsgC5hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Kj7sbogi;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C394606A32C;
	Mon, 30 Nov 2026 12:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C394606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Kj7sbogi
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=PJPcvyG+opNEwxLmzP11dx9Bb0tcHo43mGChffTV4d4=;
	b=Kj7sbogikaLk8ZFXPPF2ISt0DsByk9Rv7S5L3tHEwhkaBihq+p1ezsLsaFm1M43U29MSfhhiP
	wEhCguqtCwqMGOGtwZ/2K1vX91/h3Mz1q7uCzayNZ+2JFGgksffh1mmCbhEEjdZgMDt0lf/cFzH
	bsbHPqtFo/KhO1fidDIJmsA=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jdN8s4k5RzpSyf;
	Mon, 30 Nov 2026 20:08:45 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 200F14056E;
	Mon, 30 Nov 2026 20:09:57 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 20:09:56 +0800
Message-ID: <34c87ce1-e1ae-45d4-bc79-a7a1a0e553a3@huawei.com>
Date: Mon, 30 Nov 2026 20:09:55 +0800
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
To: Ben Horgan <ben.horgan@arm.com>, Yunhui Cui <cuiyunhui@bytedance.com>,
	<tony.luck@intel.com>, <reinette.chatre@intel.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <babu.moger@amd.com>, <fustini@kernel.org>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <fenghuay@nvidia.com>,
	<shuah@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
	<linux-kselftest@vger.kernel.org>, <kunit-dev@googlegroups.com>,
	<linux-doc@vger.kernel.org>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
 <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
 <668e9486-6671-42c9-a2f4-ff1149e40b4e@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <668e9486-6671-42c9-a2f4-ff1149e40b4e@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/11/30 19:22, Ben Horgan 写道:
> Hi Jinjie, Yunhui,

Hi Ben,

> 
> On 30/11/2026 06:15, Jinjie Ruan wrote:
>>
>>
>> 在 2026/11/30 10:29, Yunhui Cui 写道:
>>> Some resource controllers can accept a wider request-ID namespace than
>>> the number of configuration entries they provide. Arm MPAM PARTID
>>> narrowing is one example: requests carry a PARTID, while an MSC maps it
>>> to a smaller internal PARTID table. A future RISC-V CBQRI backend is
>>
>> We have been working on narrow partid  for a long time. Could you please
>> drop the patches related to MPAM narrow partid?
>>> Link:
>> https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.com/
> 
> As I see it, there are 3 different options for the use of PARTID narrowing:
> 
> Static mapping.
> 
> A static MPAM PARTID narrowing mapping. Jinjie's existing PARTID narrowing series [1], is the latest
> posting on this. This is an internal mechanism to the MPAM driver to provide more RMIDs to resctrl.
> The MPAM driver uses (reqPARTID, PMG) for RMID and intPARTID for CLOSID. This works, without
> altering the user interface, resctrl itself or the interface between resctrl and the MPAM driver.

Yes, the current static solution is like this, basically there is no
need to change resctrl, or the interfaces between resctrl and mpam.

> James also has a prototype branch [2] which has some known problems but demonstrates that only the
> MPAM driver needs to change.
> 
> At components without PARTID narrowing non-aliasing controls have to be hidden, e.g. any MIN or MAX

Yes. In the v8 discussion, if both narrow partid and alias control are
not supported for a class, the narrow partid feature will not be enabled.

> controls. The number of controls needs to be sanitized to the smallest number of intPARTID in any MSC.

> 
> The static mapping is useful for existing systems without many PMG in hardware and that don't have
> important non-aliasing controls on the MSC without PARTID narrowing. If monitors just match on PMG

Yes, if there are few PMGs, then there are few monitoring groups
available for each control group. In this case, more monitoring groups
can be supported through narrow partid for mpamv1.

> rather than (PARTID, PMG) as will mostly be the case in MPAMv2 then the static mapping doesn't give
> us anything over the default MPAM driver policy of a 1-1 static mapping.
> 
> Dynamic mapping.
> 
> A dynamic MPAM PARTID narrowing mapping. Again the MPAM driver uses (reqPARTID, PMG) for RMID and
> intPARTID for CLOSID but it changes the mapping at monitor group creation to allow more flexible
> placement of monitor groups.
> 
> This was prototyped here [3]. Similar to the static mapping in that it provides PMG constrained
> MPAMv1 systems a way of having more monitor groups. resctrl would need to have an arch hook to call
> into the architecture on monitor group creating so that the MPAM driver can create the mapping.
> Similar to the static mapping, the non-aliasing controls at MSC without narrowing must be hidden,
> the same intPARTID sanitization is needed and is only relevant for MPAMv1.
> 
> User-controlled mapping.
> 
> The MPAM driver uses reqPARTID for CLOSID and lets resctrl control the mapping.
> 
> To make full use of MPAM PARTID narrowing the mapping of the request control ID (reqPARTID) to the
> internal control configuration (intPARTID) would need to be made visible to the user. For each
> resctrl resource (L2, L3, MB, MB_NODE)* there could be a set of internal configuration, e.g. for L2:
> red, green, yellow and for L3: owl, robin, nightingale and for MB_NODE: wolf, dog, fox... The
> internal configuration would determine the actual hardware values, e.g. red could be the cache
> bitmap L2=0xff00. And in the schemata file you would specify the internal configurations, e.g.
> L2:0=red;1=blue
> L3:0=owl;1=nightingale
> MB_NODE:32=wolf;64=fox
> 
> *L3 and MB will need the same mapping if they are backed by the same MPAM class.
> 
> With a user-controlled mapping there is no need to sanitize to the smallest number of intPARTID as
> each resource/mpam component can have a separate mapping. This allows having a heteregeneous number
> of controls at different points int the system. Non-aliasing controls, on MSC without PARTID
> narrowing, don't need to be hidden.
> 
> The user-controlled mapping still makes sense when RMID is not scoped to CLOSID and so the only one
> of these proposals than is potentially useful across architectures. It is however a big change to
> the resctrl interface and would need some good justification.
> 
> From an MPAM driver point of view the static mapping makes sense to concentrate on first. Any
> changes here can be fully within the MPAM driver. After this we can consider whether a dynamic
> mapping would be useful or if a user-controlled option supersedes this. The MPAM policy for when we
> make use of the static mapping and if we need any flags will need to be carefully considered so that
> we don't make future options harder.
> 
> Yunhui, does your series fall into one of these categories? I haven't looked in any detail but it
> looks to me to be a constrained version of the user controlled mapping. What's are the motivating
> usecases for this series?
> 
> [1] https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.com/
> (Same link as in Jinjie's message)
> [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/log/?h=mpam/narrowing/v0
> [3] https://lore.kernel.org/all/20260413085405.1166412-1-zengheng4@huawei.com/
> 
> Thanks,
> 
> Ben
> 
>>
>>
>>> expected to need a similar mapping from request RCIDs to controller-local
>>> entries. Resctrl currently uses one ID both to identify a control group
>>> and to select its hardware entry, so the smallest table limits the number
>>> of groups exposed to user space.
>>>
>>> The framework uses a logical control ID in generic resctrl while each
>>> architecture selects a hardware entry according to its own model:
>>>
>>>                          generic resctrl
>>>                         logical control ID
>>>                                 |
>>>              +------------------+------------------+
>>>              |                  |                  |
>>>             x86             arm64 MPAM       RISC-V CBQRI
>>>         direct index        MSC mapping     mapping (proposed)
>>>              |                  |                  |
>>>        hardware entry     internal PARTID    controller entry
>>>
>>> Without controller-local request-ID mapping, the same request ID directly
>>> indexes every controller. If g1 configures only A and g2 only B, g1
>>> cannot select its private entry in A and B's root entry while g2 makes
>>> the opposite selection. Each group therefore consumes an entry in both
>>> controllers. Controller-local mapping makes these selections independent,
>>> so A needs entries only for the root group and g1 while B needs only the
>>> root group and g2.
>>>
>>> This series gives control groups logical IDs. A new group initially
>>> selects the root policy and consumes no private entry on a narrowing
>>> controller. Its first explicit policy write allocates and programs an
>>> entry only on the affected controllers, then publishes the
>>> request-to-internal ID mapping. Controllers that have not been configured
>>> continue to follow the root policy. A same-value write still creates a
>>> private policy, so a later root update does not change it.
>>>
>>> Entry reservation is completed before a multi-controller policy update
>>> and mapping changes are published only after the entries are programmed.
>>> Group removal maps requests back to the root entry before an internal
>>> entry or logical ID can be reused. CDP keeps separate data and code root
>>> entries so the default policies remain distinct.
>>>
>>> Identity-mapped architectures retain their current behavior, and I/O
>>> allocation continues to address a hardware entry directly. The generic
>>> framework supports both direct-index and mapped controllers. The RISC-V
>>> backend itself is outside this series.
>>>
>>> Base: next-20261127
>>>
>>> Yunhui Cui (13):
>>>   resctrl: Introduce interfaces for logical control IDs
>>>   resctrl: Add prepare, commit and abort hooks for control updates
>>>   resctrl: Add a release hook before logical control ID reuse
>>>   arm_mpam: Record PARTID narrowing capacity per MSC
>>>   arm_mpam: Select PARTID narrowing per component
>>>   arm_mpam: Add an internal PARTID allocator
>>>   arm_mpam: Add request-to-internal PARTID mapping
>>>   arm_mpam: Apply PARTID narrowing to resctrl control groups
>>>   arm_mpam: Separate request and internal PARTID limits
>>>   arm_mpam: Map CDP data and code defaults separately
>>>   arm_mpam: Add kunit tests for PARTID narrowing
>>>   selftests/resctrl: Add a test for control ID allocation and reuse
>>>   docs/resctrl: Document logical control IDs and hardware entries
>>>
>>>  Documentation/filesystems/resctrl.rst         |  88 ++
>>>  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
>>>  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++-
>>>  drivers/resctrl/mpam_internal.h               |  25 +-
>>>  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
>>>  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
>>>  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
>>>  fs/resctrl/ctrlmondata.c                      |  28 +-
>>>  fs/resctrl/rdtgroup.c                         |  18 +-
>>>  include/linux/resctrl.h                       |  17 +-
>>>  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
>>>  tools/testing/selftests/resctrl/resctrl.h     |   1 +
>>>  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
>>>  13 files changed, 2470 insertions(+), 62 deletions(-)
>>>  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
>>>
>>
> 

