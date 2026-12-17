Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468009;
	b=T2Q9oG2NNkk6HL9768C1DV3EQ6AUjoT5+W64BioH+5enwt7C1TZ5ilSwqqsfkm58g1uG
	 IjrjpvDiKXgLFyVtprLSqmGw2B/xcmloeCfe63S9msICnFAuP1N8HMqT7ZVwRcD/nzwc1
	 Z4FS8+mvc03KuoB+eWLijJUKWLH6ccW3UA+YTP8tbxM9UIvO9+AkaZEvApuETu0A5kpWl
	 7Xu2rhmnuTjOrpXYiGjyir7KKb8FuzTxatTrGxI2zM1QZ0nh7vvi/vE91x6W5uCvxyjQF
	 Dp3Lfpcq5wvMqoI1S6c1Uu60FWl9npOyAO5+0nV7pP0FuNjHEr2Kn1zbbK7joEIdG+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=R8WX4g3fdK+F5Y8z73JRsUrMDZ8fq+ZAsPAAdR0eL6Q=;
	b=YfU4XOqijbFoNNuoc4NLLejFdRp8FjYL99UTD6XqmNJhGuECuqlJCW9zxoXzBZbDj3K+
	 ndUUIiBC5lQUmBPsvATh+QHNjuK6sso+0vQUek4q8+jve9OOb2MubC8VH/5H2XcvKL+sP
	 t8E7Na4m5c2298nGGwyE8zHbXdz/f2Ofo2bFEhKo+WNA3T/zcxQEq76eEymnDoZ0tuKKK
	 skDZy/IDJLkS+RfwNgkPODUu5BfH6zoyl1gLcGT58KB02sT43ZQWv5SdXS7Mbn8LOp8q8
	 qPOdMwiAZHupgmZO9fF8RS5HU60RzuGWM/DFyKDUMjktt0TlIhZTxs9c1mXVPx3MvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPedv+sr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8FF606A32A;
	Thu, 17 Dec 2026 00:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPedv+sr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D101F01568;
	Thu, 17 Dec 2026 00:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468009;
	bh=R8WX4g3fdK+F5Y8z73JRsUrMDZ8fq+ZAsPAAdR0eL6Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NPedv+srjUbwnwR0p1jJ7bb65Bf+IpSg7BiOI6WG1FyFuGjGjaafTa62ShHKYB0qx
	 ZvFK+l4H25Q0tR/a2JOso0ttqFHyOdshgcNcarmMkD2ZxF+NAGIag6UiDtJXHA14Nf
	 iLoboAtdBHUcXA/WCFKJv0Mgn7EoLr255VkXOrahhN5NKbm/FKPvHHXnisGq0XqMgV
	 nuOIHkpt4O3KYnGk+xIr2syKN0KkshdQyvHRhJXQgkvK2K8ksZYjDX9j6jPxTfd/z+
	 RqF/9wPOFNDid8xPyrLX2JHO2CWqrvXAdCTc1P+H6zK9C7gpfQiFb2bk216wkBGTtg
	 0N2zREv1RSkZg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9823808236;
	Thu, 17 Dec 2026 00:40:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net-next v7 00/14] dpll: add a simulated DPLL device
 driver
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179746800790.2029169.17865734309671861010.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 00:40:07 +0000
References: <20261207120849.1074905-1-poros@redhat.com>
In-Reply-To: <20261207120849.1074905-1-poros@redhat.com>
To: Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 shuah@kernel.org, rdunlap@infradead.org, jani.nikula@intel.com,
 vadim.fedorenko@linux.dev, arkadiusz.kubalewski@intel.com, jiri@resnulli.us,
 ivecera@redhat.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 13:08:35 +0100 you wrote:
> The DPLL subsystem has no in-tree driver that can run without real
> hardware, so core changes and userspace tooling are hard to exercise in
> CI, and the pin-on-pin and reference sync paths see almost no coverage
> outside the vendors' labs. This series adds dpllsim, a simulated DPLL
> device driver, together with selftests that run against it.
> 
> The driver is controlled through configfs, following gpio-sim. Writing a
> clock ID into a device directory and setting "live" to 1 registers a
> DPLL device with the core. Pins are directories under pins/ with their
> type, frequency, direction and priority as attributes, and all of them
> are registered when the device goes live. The split between creating
> the configuration and going live keeps the register and unregister
> paths reachable from userspace, so they can be exercised repeatedly
> without reloading the module.
> 
> [...]

Here is the summary with links:
  - [net-next,v7,01/14] dpll: dpllsim: Add simulated DPLL device driver
    https://git.kernel.org/netdev/net-next/c/bd0870fd9928
  - [net-next,v7,02/14] selftests: dpll: add test library and device lifecycle tests
    https://git.kernel.org/netdev/net-next/c/823f2e95db51
  - [net-next,v7,03/14] dpll: dpllsim: Add configurable pins
    https://git.kernel.org/netdev/net-next/c/4a3c094eddef
  - [net-next,v7,04/14] selftests: dpll: add pin enumeration and property tests
    https://git.kernel.org/netdev/net-next/c/9b90c11c1f77
  - [net-next,v7,05/14] dpll: dpllsim: Add support to set input pin state
    https://git.kernel.org/netdev/net-next/c/74941e918534
  - [net-next,v7,06/14] selftests: dpll: add pin state tests
    https://git.kernel.org/netdev/net-next/c/118651319ef0
  - [net-next,v7,07/14] dpll: dpllsim: Add support to get/set priority on input pins
    https://git.kernel.org/netdev/net-next/c/b2cd5778dd7f
  - [net-next,v7,08/14] selftests: dpll: add pin priority test
    https://git.kernel.org/netdev/net-next/c/275b17b9cbe4
  - [net-next,v7,09/14] dpll: dpllsim: Add support to set frequency on pins
    https://git.kernel.org/netdev/net-next/c/324eae9aabcd
  - [net-next,v7,10/14] selftests: dpll: add pin frequency test
    https://git.kernel.org/netdev/net-next/c/3a272d06c468
  - [net-next,v7,11/14] dpll: dpllsim: Add support to adjust phase
    https://git.kernel.org/netdev/net-next/c/c2d070ce2549
  - [net-next,v7,12/14] selftests: dpll: add pin phase adjust test
    https://git.kernel.org/netdev/net-next/c/1da7eac8f369
  - [net-next,v7,13/14] selftests: dpll: add concurrency stress tests
    https://git.kernel.org/netdev/net-next/c/9433ece0ec7c
  - [net-next,v7,14/14] selftests: dpll: add reference leak tests
    https://git.kernel.org/netdev/net-next/c/8e79215bab42

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


