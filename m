Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027010;
	b=esCJ0fZRHxt17KlYRikY+zsw+q3niYWrp4ZbEsfJkXxsIwCUxjEkp7EyFf959KruXE51
	 BJPiqY7peEC9hnorOjXCRTgVIiY7QceaqhWZbplzY2POhR4RCB+8vbyhFGwCe31QGF0EP
	 i+9ADUUbyNHt6ecy8kE21W/tgaztiejoeckjhRmraNNvAjTyOrMi/Qn+TranP5t5WYfDu
	 +eFFOUhr1FHyW7DyDIrjbg+o+DJc6Aql9SjgMgxQkZ+6O3Mh3IaPDJxJ3ygMR77Vn95BJ
	 9twBLEfYY2alcftywCooKNrMtBBEN53voA8veVypBWAIJCnPLYLRi+6Bkp0mz4LpGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=F34rl5ZmTAzCJi17UzUFNwIWmsK4BnWRjzabPw9m2TM=;
	b=KgRvk4XxHULonRp0ar6/IhrJpArxZewx+fwFE5caw92ElJtO1WXVjI6AJSAa+QLdT4m0
	 pFRVuQIWlNmbvL7y1PDIAX6mbaTRcKHH2DkiiZnucMMgVjudDLjL3/AZQ+0fk3ZIGPH3f
	 L2eAS5a+LxShoK2IQGZUVyyHT02JrKokoGcchERtXJJOtcBNpCE473TdATgTbh9nB5ojJ
	 PDuRnz0UHM8DjcpICyS1eFHCz8usuZPrhlsU85wXSgZ2q13cAcDUrfCp/k2gGOBJpBrad
	 UIbfPwzDXFfrwP3JbFlbrf6YXfjJxxOJoB6gUSqKMribiI1buDsT04PTlD4je2MfQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0zpMwr7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E504606A31A;
	Fri, 11 Dec 2026 22:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0zpMwr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64E2F1F01564;
	Fri, 11 Dec 2026 22:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027010;
	bh=F34rl5ZmTAzCJi17UzUFNwIWmsK4BnWRjzabPw9m2TM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Y0zpMwr7pmanlSKVn9/MZXQOwETLz1/ZzJWLZPyeVa5YPkMk6JiDThFYcU0XSYPBl
	 1P3y67Ofb+/qTWB/u8dUmmhUy916KlunD4JZyWtbzKvxirlQdV3F8BeCv3IiYhgsUV
	 Yo5HI+acZxIc0vHQB7FM7cTur41Q0upH2IFPW3rRH/vDS5oD/fLTgLppUfy6rZXMSp
	 yv/ohfmDTyTkFi7KQVxUoMhop27caEgau4R8TJP0LBYzW5KHBWu4mu9HQpz4lskViu
	 qLY7BDMn6Ni/ZMDS768JvD6yYHPzobh1HnAC3VpLEWERX/2yOqTONpKENLPgWskbC0
	 AGGEw4hs2KLPw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BF93808236;
	Fri, 11 Dec 2026 22:10:10 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] net/sched: reject binding actions with a goto
 chain
 of another block
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702700915.976783.4570189396321783632.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:09 +0000
References: <20261206102012.2264-1-mumer.mobi@gmail.com>
In-Reply-To: <20261206102012.2264-1-mumer.mobi@gmail.com>
To: Muhammad Umer <mumer.mobi@gmail.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 05:20:10 -0500 you wrote:
> A tc filter can bind an existing action by index. When that action
> holds a goto chain of another block, classification continues in that
> block and the qdisc owning the binding filter can receive class
> pointers belonging to a different qdisc.
> 
> Patch 1 rejects such binds, patch 2 adds tc-testing cases for it.
> 
> [...]

Here is the summary with links:
  - [net,1/2] net/sched: act_api: reject binding actions that jump to another block
    https://git.kernel.org/netdev/net-next/c/7ed7f79b82af
  - [net,2/2] selftests/tc-testing: add gact goto chain cross-block bind tests
    https://git.kernel.org/netdev/net-next/c/c4673dc5556f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


