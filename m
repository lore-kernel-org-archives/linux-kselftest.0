Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585209;
	b=ZN0uVI8X6BrWiormKx0DIiFeHw6+JGdEAThYSUAIsQf6alBUzkuHmSOFU+3Cp32iuKPZ
	 hZsoRQpAJn6ngr8mTuKbouaulOWwICEPGXNCkwvJmKJlamz8FvB8dmWpq/QQfMNwf7lpV
	 Z1xn7td4A4udkDEn3CUO7GuXyuRExW+F+oGg7oMxX9bDzeAq6T7JlQ0GdVPoPVQysyaWl
	 8X9HjHRZ7lAPXVOUk4BQP5g3/H872l1MMIZ10OVoaEPugV1R4nNWTscEDH1H8b/Q+O0Rl
	 zohfDen9k1f6ULVhKk/xpnjVFZB8GCgQPkxn2Mmrry/ff81NwLSp4LZeLlji0nsLXVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=O0k+ic5OE9vRoIMF26TzbU/Y884hayYzWyWhxi44pjM=;
	b=qE36N/5TvV99uQQ4UKOudkFEsXTDeUPaH79ccZtVQF2uJdmMILB8zXFQIqPIg+Wq6vni
	 VYido6F7ZPh6edeSS4qfKELP47Bb+wr4rvXNMdNpEe0uEvHqZ4kua+SfTkPusyAeUAqax
	 D+3QhYWup6AqcVNgc15u9ifmXgnOsJpVDGRoZbcr38Gcr+M3n26voO+U62nKxZ7V0hWnR
	 WF+vHmMybb9dRqodJe8tFjk6qiuaaCJi0o/O5JXDNsRETp+nFZ3dogtdsMH91gcGEdIWg
	 1AkmF9xJwyOVXYOnpjuhtvT7TMrGvqjkuJYWkFyO+wZzDFT8yZX28KSObUS8XCEuYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHSEvpy1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CF5606A68F;
	Tue, 29 Dec 2026 23:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHSEvpy1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5681F000E4;
	Tue, 29 Dec 2026 23:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585209;
	bh=O0k+ic5OE9vRoIMF26TzbU/Y884hayYzWyWhxi44pjM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XHSEvpy1cFogP/vmG4HFIz4UKz0hYw71rQrQEaLBXyjkvKnrSxR4vLJK7xGWvezBy
	 Egz6jdamVtv6GeZi+NLFzCwT1OM6FqK0ztNE9O3CdE2PfMdEkNOoZdF1RhfyBbPiy6
	 SrpOCGdlRd+wAZOu4ic4BsWCfDqKTZEL+luhdLrHPPt0NBZxE4EJAZl4rV/FcJqvr0
	 SR+rLJVNzlHJcWPuMzyxHxLkSvc2l7NSyvECc7yc8wXIq3o9ss6V2dS+MzA7g8Xkrl
	 X0nP+mKquhein2OTlyzEbA+lvW6bDbdxlFb1PuRcmecBGL25GVmXf3jnpOORPi6jYI
	 Up8Xffk1z9jAA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3EF30380820F;
	Tue, 29 Dec 2026 23:00:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next] selftests: openvswitch: flush the upcall
 listener's
 first line
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858520778.3100008.12703972894367349789.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 23:00:07 +0000
References: <20261229042851.4185779-1-eva.kurchatova@virtuozzo.com>
In-Reply-To: <20261229042851.4185779-1-eva.kurchatova@virtuozzo.com>
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: aconole@ovn.org, echaudron@ovn.org, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org, amorenoz@redhat.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, dev@openvswitch.org,
 linux-kselftest@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 29 Dec 2026 06:28:44 +0200 you wrote:
> openvswitch.sh waits for "listening on upcall packet handler" in the
> output file of the ovs-dpctl.py upcall listener, but the line stays in
> the stdout buffer until a MISS upcall, printed with flush=True, flushes
> it. test_tunnel_metadata thus fails its 5 second wait unless some other
> packet reaches the listener first.
> 
> Flush the line when it is printed.
> 
> [...]

Here is the summary with links:
  - [net-next] selftests: openvswitch: flush the upcall listener's first line
    https://git.kernel.org/netdev/net/c/c169d9028775

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


