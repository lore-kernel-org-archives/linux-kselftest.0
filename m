Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962826;
	b=aOlxOmSFRMtb9dIKPylmakGUgvmMlvikHMaVdUQDctKmk+myAPrX19ZErxXDEGDT7v7V
	 VMEj4r8rbAkT8cI2dbRryoc76uKwDzobst3gGKQTMTX7RwZjrQDwQKVlJ23R9nXtug1FJ
	 ezt2hDr1PsXhgh4tg5CkSaOTx/i+00N0lBQd9GT72TE31PZ7mcf2hAT9d+jlLs1/XQuEW
	 TxvgoTpFPGV4/OMm4q3p8wEW+qSZJjdRx+cN4Sz0Jfjk9kQnZSxO7h/JIKe0gAEDnnCdf
	 sT4bnNVDIZBrTL8ydZMhUEUeCV1at76ltLopnCzKyPl76tZX2SR219fg7qXRQE3/DCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962826;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wI9TIwPHNlqRzbi7GrGGdfBvhNlW6/OheTyi+vLY+k8=;
	b=VxYmWm8on69yONzQTCb2jWV5q3NdvhULo6H7VqkI/VFXsxXyCJMVb7v1HdEwtq8+kqm2
	 6q06JHGVrMhZ004h3Zcon4EnL6P7/GNbhlk4+WIC320KiLbtLnq+MER5JuojqXTH7RKkz
	 NQwpSD8YrvU86kup4Rb7j684bj0f8OADyzEibSse27xpOt9xgoraImsFhauj060cbx7HO
	 D/EiZSn2WDq3a1/nGjS2nOAWld+oWX/xZhH9B6TNr3rKrnU3wWi131omigtDPfQRvVoSQ
	 FboQHsU2R45NAVJjX2C8ohs1+6rFVNfMLPaTZFuF4YHPc3/s5lD+UK5Pjb/3RSa9Hsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWvno+Wd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DB9606A68F;
	Fri, 11 Dec 2026 04:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWvno+Wd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00541F00A06;
	Fri, 11 Dec 2026 04:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962825;
	bh=wI9TIwPHNlqRzbi7GrGGdfBvhNlW6/OheTyi+vLY+k8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SWvno+Wdp8pvRpmAjDk1fYf1106IGcwrdxkU5H1v2pkJ3cmTkv5KpRWNNY/Q+6j1R
	 tHalnENcNjThH3yg187GWAEDT1eteQ6iyNmApnl8OsO3NYo5kncFeucotCxjH4+s6V
	 hTomTJ+GCGsGG3mPavkFZDkpHDfRNnvKgIbDHLkQQZLqtuXD3MbKYg5v1AaiHIoORD
	 3g5ipuPU4PjAqhMPFT+51Zm0vBae7XCH3BuRJKQzvb9yqJ3VVlIgoER1Q/cwaE2Db9
	 RGFIuunk+Ip/VuwHhqdvpbR99mCJPNQWSCKFjqZzQuhZP5Ym1hTU1cEMMGwaTzf5RV
	 b9bsFG/Co8TmQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B693803221;
	Fri, 11 Dec 2026 04:20:25 +0000 (UTC)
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
Subject: Re: [PATCH net-next v1 1/1] selftests/net/openvswitch: terminate
 namespace processes before deletion
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696282415.4064330.5587712258728272185.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:24 +0000
References: <20261206092927.2282478-1-houminxi@gmail.com>
In-Reply-To: <20261206092927.2282478-1-houminxi@gmail.com>
To: Minxi Hou <houminxi@gmail.com>
Cc: netdev@vger.kernel.org, aconole@redhat.com, echaudro@redhat.com,
 i.maximets@ovn.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, dev@openvswitch.org, linux-kselftest@vger.kernel.org,
 i.maximets@redhat.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 04:29:27 -0500 you wrote:
> ovs_netns_spawn_daemon() records only the PID of the process it starts.
> A daemon such as socat with the fork option can leave children behind
> when cleanup terminates that PID. Deleting the namespace name does not
> terminate the remaining processes, so a live child can keep the network
> namespace alive after the test exits.
> 
> Send SIGTERM to the processes in each test namespace and use the existing
> bounded wait before deleting its name. Keep the sweep before deletion,
> while ip netns pids can still find the namespace's processes. Cleanup
> remains best effort if a process does not exit within the timeout.
> 
> [...]

Here is the summary with links:
  - [net-next,v1,1/1] selftests/net/openvswitch: terminate namespace processes before deletion
    https://git.kernel.org/netdev/net-next/c/faa34d8e6fbc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


