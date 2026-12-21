Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854214;
	b=5fbLQoeHaec5kv7GOZYIQwI5RcSmUCjQ3GmVFB1eANFU0tYrmDEzE01ztoEZHIPfB+Tq
	 wAwBxgjoMgnksQZ3DZ9XJQzhpj/34djIxB+FTix3lVcoQeLqj9gLAl0S4p8/KdrhxDD34
	 zc/RdVHakHPbA4eDGsgQszoac0BBXbseY31LdsR4jqheC4W93DiKynaeW4dGGnMfA6hW3
	 hFkb4TnFOKVDi49B3WNGy7yUKcVeGoscgg78Zk5HOBDrHQ9T+p2DLihZARBU7WDtmelnZ
	 hYJOzLFL/jINIuBQOu67ooaZ2wdY2qx5ssuOrjjdYPk9MEBy73+Nw+s8oM3RlUlJPAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854214;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=j56lW60jhV0WDyh/m29w1fSijVtsaNE4iQglZdC29LY=;
	b=INOrurv8c+ICVXWy/y76aUj9mgh2oTEQbHNTIhGJ6e0VTmcaaEZi/sKv82nHlMQ4B7GH
	 38PjCJsSzhbVC8Wgr3f5FX8qNRcuVBwmmY2gT6mssCvNnuMIbTL9HTt+pUQ33E65ACmuG
	 7LyzL67bk+iCGB+G/dnzQt+QjKAFTEoI92hFOaCEBDC3U9b1xtkc1SEMsiUYVPFiZn3S/
	 vMlMqwO1vjLszXfTJrHgDlxJtDJDe/4ZENCRhghPWMSpZHZVK/03Ii6mWhh5fT1BbgDSx
	 /h3jT5rV5S/1D32QJfz5lkk2eiB6ICDK4mmyo6H2dKgpJku6jlSgrKEp52iHK+Ga6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Swcr4u2H;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0B6606A31A;
	Mon, 21 Dec 2026 11:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Swcr4u2H
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=j56lW60jhV0WDyh/m29w1fSijVtsaNE4iQglZdC29LY=;
	b=Swcr4u2HsoIzuXfm2Z+hu7nCJK5Ow+xvbiGvuQmAxifUinN0gaqUZVvUktLIt0s0NIl7wlwhf
	Q/IRal4ecAK3fUgxIlRnUgWLb/+HVcNM8BxZdv/f9GICCvzJMcgbifgb6CMP3OMyzdUp5b5gtP9
	jB+WkmdVqj0xt6s9S7I6U10=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jtGsY2X8yzRhWb;
	Mon, 21 Dec 2026 19:55:13 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 7320840538;
	Mon, 21 Dec 2026 19:56:49 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 19:56:48 +0800
Message-ID: <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
Date: Mon, 21 Dec 2026 19:56:48 +0800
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
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <aykLUq5PNfLitGn2@willie-the-truck>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Hi Will,

在 2026/12/21 19:19, Will Deacon 写道:
> On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
>> Syscall User Dispatch (SUD) redirects syscalls issued outside a
>> userspace-specified address range to a signal handler.  Returning from a
>> signal while SUD is active executes the sigreturn syscall from the signal
>> trampoline, which must not be dispatched; with a locked selector this
>> recurses infinitely into the handler.
> 
> ... but why? This thing is basically a rootkit in a trenchcoat. Why do
> we want it on arm64? The original motivation for x86 was, I believe,
> related to running Windows games but we've already got enough craziness
> kicking around for that (e.g. broken emulation of split lock atomics)
> and so I don't think we should be adding more crap like this for a
> use-case that I frankly couldn't care less about.

SUD is not only a Windows-games feature: gVisor's systrap platform uses
PR_SET_SYSCALL_USER_DISPATCH to trap syscalls:

https://github.com/google/gvisor/commit/a45d6227b521012109cde9a942d644d778eb773b

gVisor is a container sandboxing runtime and already supports arm64;
without SUD, systrap has to fall back to a slower seccomp syscall
interception path on arm64.

The patch does not add a new feature or a new ABI. SUD is already
provided by the generic kernel code; the patch only implements the arm64
hook (so sigreturn from the vDSO/sigpage is not dispatched) and selects
ARCH_SUPPORTS_SYSCALL_USER_DISPATCH.

SUD is per-thread, opt-in and does not grant any privilege beyond what
the thread already has.

Measured on arm64 in a KVM Firecracker microVM with pinned vCPUs, gVisor
systrap getpid benchmark (1M calls, SUD vs no-SUD):

    2 vCPU: 4509.5 -> 4269.8 ns/op (5.3% savings)
    4 vCPU: 4369.1 -> 4175.4 ns/op (4.4% savings)
    8 vCPU: 4485.4 -> 4352.6 ns/op (3.0% savings)

Thanks,
Jinjie

> 
> Will

