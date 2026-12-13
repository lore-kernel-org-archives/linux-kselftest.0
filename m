Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136818;
	b=bEcepHVMOcqDZPNg2ApnPgkNr1ED6D6bNas6EPWHdXI8KPss0Jx2SzL/RYe2ELYqyUvC
	 2ZrLmiRbd/vDzd97S2bdq35TsfLrzb7ppDHhcYDO0M6JoDglHX2zf/MAUy8jNFlCP0G1C
	 6FqmB/q7vCfY4+nHMM7+2lDoJqQdV8FbvXTDtwB5/yF3ZCJ5gucR5VMvQuOmtvSnUry4m
	 p3AYB49AlrzCrG6GTAs10AYDG5UVcn0vPJBbH45zCrPjTZ55z+GHDoMZ/5gp5pn9M0Ph+
	 ylWyu6JhXnHynpqoNUVUsZ+x6wR82mAHqU0/SBrjh3eV11wH1TPJ209Ul0S116HZF7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136818;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=B5bECqylWVaBJLuYnFFbdhzj2Mcqr/2NYFRKiKTXl10=;
	b=mFAL3xZS2NxKeV4O4OQbtWWoBLDIUBzZDpiAfLgOND/LVfNIqwIICUwtd35NMhb2XGCa
	 /wlB02r7UMKRE0YnU6HfMFA8C9I1FPPKYX9faY3/5plde9sJSi10TfTknkK0UW9t1Nb4r
	 8vFwPOxlOen4+V7NmROu5UW4gaeFqiWmrOCYI83QEixm9C1L28uBFSRl9QPFgCrTsU4Ai
	 EsQugq2tcAWlJr4qG4kfZH690xD4L/g/KNqKxIhNhDyTBuxFUo0GtQ8bCk/RHUzj47A0i
	 dWXBMdoTlYpjuUbQEEqYCuhFXcZzA3HX2eid/5wyBe2T8XpGVL05GvYxKo2awKR3C0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+He5FlB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5DC606A327;
	Sun, 13 Dec 2026 04:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+He5FlB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0DEB1F01563;
	Sun, 13 Dec 2026 04:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136817;
	bh=B5bECqylWVaBJLuYnFFbdhzj2Mcqr/2NYFRKiKTXl10=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=C+He5FlBFW27HfqzOdCu32EAUTqOfJ4dxMFfCVI8iQ5LnFuXy/H3FhqRvNMhiekDf
	 U7Ctcotw0f5TMi00gTb8ZLRfrsmMcY3w5EynL6pZGUelWUFBxOnITIdzR0uToVSMnd
	 gF9gBlwACqjOSaUj6t2zyMQh5UTAJn5mBuqGkvul82aS4DF/3rHixLCDD6TvsB/VLN
	 mxsAyWhFGXr7G+277IFrGUCBWJ694xlB9A4ZTAafZrCPRf2+xNis7Al/lEZXXlmysf
	 CvL7o+l0oHu6+hNj9z7TBvYsBgrDwV2I0KSO5kLWDczMwQubZEwLLZaOR3dJGyzOdQ
	 UfXdXmxn1PwRQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B2B3808236;
	Sun, 13 Dec 2026 04:40:17 +0000 (UTC)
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
Subject: Re: [PATCH net-next 0/2] selftests: fib_nexthops: Reduce run time to
 under a minute
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713681614.1630761.3094196528912540194.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:16 +0000
References: <20261210114219.2103883-1-idosch@nvidia.com>
In-Reply-To: <20261210114219.2103883-1-idosch@nvidia.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, willemb@google.com,
 dsahern@kernel.org, horms@kernel.org, shuah@kernel.org,
 linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 13:42:17 +0200 you wrote:
> The selftest takes over 20 minutes to complete, mainly because of the
> 5 minute sleep in the four torture tests. It is therefore frustrating
> to run as part of the development process and it also consumes valuable
> time in the netdev CI.
> 
> Patch #1 reduces this sleep to 5 seconds while triggering the original
> bugs these tests are meant to catch more reliably than before. This is
> done by increasing the rate at which nexthop groups are replaced and
> their members are deleted.
> 
> [...]

Here is the summary with links:
  - [net-next,1/2] selftests: fib_nexthops: Reduce torture tests run time
    https://git.kernel.org/netdev/net-next/c/8c6987ec61d6
  - [net-next,2/2] selftests: fib_nexthops: Reduce FDB ageing test run time
    https://git.kernel.org/netdev/net-next/c/2b514bc3e265

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


