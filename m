Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730869;
	b=CnZbt8JsQxPyVJiQ+2AtkEFlWoqEoXdiYG7l9YCMXB+9RNl0ZMYZnl2zZVwUmiyyFPK8
	 FRXBATWv65ZLyQcDFidsL+JJmMaD7rdKVid4Ik5TCqCJ7gjAiugDODuMVFDDaD8+gOo6L
	 5093B6zIrIprHd/kNy6JRleHZc80o1xMWSsgYmTMnE6Em+Yc0SaHs3dbiY4I1T58iv0Z7
	 SBJ5apzZfla+uR5bgzr9aXYUCxPiBai3LlvItnEyXM70dHgMhl9bJBYiwb7cDBdyuT/ZE
	 pNfPmXurjDhIjJGsrSZ+twm4QHMwU3BIauwHtoVfLiOeqICRzKvUx6or8ueBMaSqccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730869;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=sIqmMbhmZgTZHHL0VkXjIhhRg9C0oHLYkJINaxWJwXI=;
	b=NK3R5e2dDueeVaG5PvMHGbkiVzY4lY3X+RqlbRuC+1QDeCPu2IkF6Ktk19vrLj8i49zn
	 BRc8JA83DmiDs1VYK5WsM9SRihGy2ciKaE9txuwPUIEFspQuAWnr4ChpTCj7G9Czv9AKq
	 tXlTlet5MUPAsJ8v/WPN6XXFtvYyRUR341RrV36efisC8zFGb1iaJI40SQQNpq51B7zz3
	 DAWq3akwekbTD6N8Iqh9U64h1L2i8qQpE+ZlF00hn9niwXGhrphk5EYqNc6Ajbf4nQ5cF
	 6VmeoHfCMmvfGNcgel0LSprE+JKjpij3jDxtzwCHdBOtH9pn3DtZYtJgbQdwrpH1CVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aET2+x7x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4813606A333;
	Sun, 20 Dec 2026 01:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aET2+x7x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1901F000DE;
	Sun, 20 Dec 2026 01:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730869;
	bh=sIqmMbhmZgTZHHL0VkXjIhhRg9C0oHLYkJINaxWJwXI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aET2+x7x1aVPqdxKtowXrZPPQ4qtm105etDnTj5YeOoCsH6mWvEtN+rn3AQJ6Avso
	 TUQqwJqMz/7ILeHFfcgAUHVPXDQoHrcmImsy5yoGS/Zpa4jrljYOlF5uLk1V3KAu/H
	 rqvjvIrvIinhWgn6XA0B96Q8f/LXz5uaePolljAgS8BCDbyyRw8DarA2YHNVBMpFxL
	 2wwMWUsGpdz3nv6APPMCiUzwUdwZRrUTNK1AW6icbP+B5SOMig9//Wijr4dd6e1ffh
	 aEgMYLNaq+p4O7EO/iwA8VqA0ipisXNfllG0t09I25TFwTdLZRhFUy6zMlGgad3kGY
	 Vj0z5WkisLFew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCA439D5FDB;
	Sun, 20 Dec 2026 01:41:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next] selftests: tc-testing: run dependsOn probes in
 the
 base netns
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773086801.2565756.13812509480564911005.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 01:41:08 +0000
References: <20261215191146.970734-1-toddfreed@meta.com>
In-Reply-To: <20261215191146.970734-1-toddfreed@meta.com>
To: Todd Freed <toddfreed@meta.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, jhs@mojatatu.com, jiri@resnulli.us, pabeni@redhat.com,
 pctammela@mojatatu.com, shuah@kernel.org, horms@kernel.org,
 linux-kselftest@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 11:11:46 -0800 you wrote:
> A test's dependsOn probe checks whether the test environment, including
> the tc executable and kernel being tested, has the necessary support to
> carry out the test. If not, the test is skipped (not failed).
> 
> Naturally, the dependsOn probe is the first thing run as part of the
> test, even before the test netns is created. But the dependsOn probe is
> run as an execute stage command, which causes nsPlugin to prefix the
> command with "ip netns exec tcut". tcut has not been created yet, so the
> probe would fail.
> 
> [...]

Here is the summary with links:
  - [net-next] selftests: tc-testing: run dependsOn probes in the base netns
    https://git.kernel.org/netdev/net-next/c/4e3891f9c6e6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


