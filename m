Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940412;
	b=b+g3U2crjhpGNRKXp5nNG6LPMXGbT2denHXd6eiquZIg5PW9ds3Y8BAMnAo1Iclu5yQv
	 jtHmLz6LL8fINaKwyy4m7Mch4ZZ317aY2crZQ8fYNLWFZV4XSTr7ezkjr18y8sEvrvF9U
	 WJlEIxLWMPlzc3fc8on9NDoxVk94t1KVX+9GlnpODt3uq0IjuBGJQN7w/DGP4yxdvr6r+
	 KIptQR17m28toydAQ1XzPitqBE30zY71relXSuMBmouvLCQ8SWBSEcr1wqepqUVCISHvu
	 XStXVrG128wWLUAoibyEdAAZT0bmCroeTsDNj7cMu6ozWo8syd74zMqs2pL6/hyX0SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940412;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=KzAO91N59Hk3BGAr44NkD8PTtlWPNMOmZcQ/c4iF2/8=;
	b=SpqJ0VMrF1nu0BZHoQugTMWLyFbhWdWnOZzJZfoWJ6/VC1m1EboQV9E9IzlAOUfm0vdo
	 +OtwNwKxFZ1EHw551dt6KEvZmSTGT9vhLvAnBxc+6iQIU2sShHjBOpusQQb8ShRrfxAyV
	 0jvn1XN+3SofM2MS2Q6RIkSE8zF4cTHX0DzcBlg0r7XGcF+f0KSw2GORzI+23cr+nxCWl
	 r3NbzIHx7JtcaHQa3QyGfjYMS60/QCx5pSLR7DcVKnIboXbfxp/SIci35SBA8fFGxK55J
	 NhoSXiDgrdks13B/EbQSiZOV4wOJiaKmRTG7+3TgEp5K1zfuMd1uq23rTnYdzGnANOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=pSk6zNDZ;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E2C606A687;
	Tue, 22 Dec 2026 11:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E2C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=pSk6zNDZ
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=KzAO91N59Hk3BGAr44NkD8PTtlWPNMOmZcQ/c4iF2/8=;
	b=pSk6zNDZjcvKbKQy3xgjBDVa5uZBthgTCClfBjQtLVIwAkZRWQTrylDcJxBH0xOxrx6jLjSFv
	gz1KJbCYbv8b157ongSKrdGMjpDx6l/j3QspAt0Ck8iI7VBkVJSa657BLTk71o9zHQ1XF8hdPBb
	7PbKMQiRaE1CbdOrV5FHInc=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jttlH1XmJz1T4Fx;
	Tue, 22 Dec 2026 19:51:55 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C95FC4057F;
	Tue, 22 Dec 2026 19:53:23 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 19:53:23 +0800
Message-ID: <dc04c59e-4bfd-4b65-be13-aacea5b9d965@huawei.com>
Date: Tue, 22 Dec 2026 19:53:22 +0800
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
Subject: Re: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
To: Will Deacon <will@kernel.org>
CC: <catalin.marinas@arm.com>, <mark.rutland@arm.com>, <kees@kernel.org>,
	<shuah@kernel.org>, <maz@kernel.org>, <thomas.weissschuh@linutronix.de>,
	<ebiggers@kernel.org>, <tglx@kernel.org>, <kmal@cock.li>,
	<yeoreum.yun@arm.com>, <linusw@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
 <aykLUq5PNfLitGn2@willie-the-truck>
 <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
 <aypUeq1iDFLIDPKA@willie-the-truck>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <aypUeq1iDFLIDPKA@willie-the-truck>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Hi Will,

在 2026/12/22 18:44, Will Deacon 写道:
> On Mon, Dec 21, 2026 at 07:56:48PM +0800, Jinjie Ruan wrote:
>> 在 2026/12/21 19:19, Will Deacon 写道:
>>> On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
>>>> Syscall User Dispatch (SUD) redirects syscalls issued outside a
>>>> userspace-specified address range to a signal handler.  Returning from a
>>>> signal while SUD is active executes the sigreturn syscall from the signal
>>>> trampoline, which must not be dispatched; with a locked selector this
>>>> recurses infinitely into the handler.
>>>
>>> ... but why? This thing is basically a rootkit in a trenchcoat. Why do
>>> we want it on arm64? The original motivation for x86 was, I believe,
>>> related to running Windows games but we've already got enough craziness
>>> kicking around for that (e.g. broken emulation of split lock atomics)
>>> and so I don't think we should be adding more crap like this for a
>>> use-case that I frankly couldn't care less about.
>>
>> SUD is not only a Windows-games feature: gVisor's systrap platform uses
>> PR_SET_SYSCALL_USER_DISPATCH to trap syscalls:
>>
>> https://github.com/google/gvisor/commit/a45d6227b521012109cde9a942d644d778eb773b
>>
>> gVisor is a container sandboxing runtime and already supports arm64;
>> without SUD, systrap has to fall back to a slower seccomp syscall
>> interception path on arm64.
> 
> So this is an optimisation for gvisor? Another piece of quality software.
> That's not exactly moving the needle for me, sorry.
> 
>> The patch does not add a new feature or a new ABI. SUD is already
>> provided by the generic kernel code; the patch only implements the arm64
>> hook (so sigreturn from the vDSO/sigpage is not dispatched) and selects
>> ARCH_SUPPORTS_SYSCALL_USER_DISPATCH.
> 
> Of course it does. PR_SET_SYSCALL_USER_DISPATCH doesn't currently exist
> for arm64 and you're adding it. That is the definition of new ABI. One of
> the reasons I merged the move to the generic entry code for arm64 was
> precisely because it no longer dragged in SUD.
> 
>> SUD is per-thread, opt-in and does not grant any privilege beyond what
>> the thread already has.
> 
> When did I mention privilege? It's about being able to quietly intercept
> system calls in a way that can't easily be detected or disabled. I don't
> think that's a great feature to have and so I'm against enabling this
> for arm64.

Fair enough, understood. I'll drop the arm64 SUD patches.

Thanks,
Jinjie

> 
> Will

