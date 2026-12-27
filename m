Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798330208;
	b=oPvxHgOOHBWtD9lA+dKf0FzAVS0OdT9mVAR7/2aE6F6EZuIaAjEQBFUmgwdeRv2OUJAp
	 ILq/fVDmtiA5CBSuysysozfIgFE7XbjRjtDLOFvdSJQH23+zQLK8qkXOVGgX03WD7wH6q
	 HJkM22xlmg+ErAGZBLPtq7EXl+/+n8A4k8HI8RGAi0CD7hRxiEqdcScEfQX0JrstCKlDy
	 YqRZeWnBTusaQ2UQWXCgeS0/nu/2CNbYXMd5IsqtP64AOQpuuoMNY3TGKUj4IJqnjBjkY
	 mcB95KNy9xA5bd4v3c840CeJelaCtr6nes4V2+ct/WbLG3UP0Cz8jqFAETtu9P2eEoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798330208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RVK2/WJNt5k0gLHht2HleYmWbJv/Knbx4K3G6Rw3ND8=;
	b=Q3/DSmclvyC5gbuHt8Zc/pr6TKEGCoMa91DFUEO1abJXhWO8Mi+zh6CdRcHbAkqjfGPY
	 26Yxtgr2MkZgOlZFzGZJVyHb9U3qI8auN+93aSGKrYOCjL20O3QexEqQy4H9ZAIbcNV/M
	 9/R/bI3ZmvHOu1/gm5Xp7YeRDkOgXduUTGLWzOeoiEezDTZOdaRU1Hbva+l8A6+rB++4W
	 IvfrS3M7juk7/j88TXY9Dp+rJDxrR3NWEr0EuxWn3H5Q7mj24IW+XYh/fHluF53QghwYM
	 3atnwRcJqgqPJYGwxX2xNOUidvyAsDuAD7z7b50FfouhUVxeoryrg0w3op4BwO1DKnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k115xvXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1813606A32C;
	Sun, 27 Dec 2026 00:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k115xvXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848CA1F000D9;
	Sun, 27 Dec 2026 00:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798330208;
	bh=RVK2/WJNt5k0gLHht2HleYmWbJv/Knbx4K3G6Rw3ND8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=k115xvXZ1mHSTePKmHzyav0lo4qPnVMo3daAjbr8dIRPQ7ywB8hPTyxFceCh3VBV/
	 hXgGBkD9BhKSirOs6ahodDjkjCqlWWcbv4/o6v25M8PthrG8cvf12TGfvEKDHCZaII
	 2P3PkqFAqfnHX7qZ+7gS+FqhVD4GTQ4Kk30T/qSRwHnpOoNLih01y2q36/OdAqsLga
	 1o5mrMHQUrOlqj6HRIdsjIYp7PvmsrviHIWPNwW729Q94Zvxws0XcDnYszkBp1ZaBl
	 2aQ2qgAUUgfl68a4oaGsxLZXaqodo8L7AWntV3NbCtZBb/Tn0orI7UMCiAWOw6gfNM
	 kK9Nwm5kGt35w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C85392653D;
	Sun, 27 Dec 2026 00:10:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next] selftests: tc-testing: cover failed changes that
 must not commit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179833020704.1086393.7373223028788726642.git-patchwork-notify@kernel.org>
Date: Sun, 27 Dec 2026 00:10:07 +0000
References: <SER-FTDC.v4.r0.20261220115540-1@mojatatu.com>
In-Reply-To: <SER-FTDC.v4.r0.20261220115540-1@mojatatu.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, jiri@resnulli.us, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, victor@mojatatu.com, kuba@kernel.org,
 bestswngs@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 12:05:48 -0500 you wrote:
> Add cases for the fq, fq-pie, htb, fw and taprio change paths. Each sends
> a request that the kernel must reject and asserts that the live state is
> unchanged: an out-of-range bucket log, an immutable flow count, a class
> delete that is still referenced by a filter, a failed fw add that must
> not install its mask, and a rejected per-TC max-sdu that the next
> schedule must not inherit. They fail on an unpatched kernel and pass with
> the series' fixes.
> 
> [...]

Here is the summary with links:
  - [net-next] selftests: tc-testing: cover failed changes that must not commit
    https://git.kernel.org/netdev/net/c/823e4d62a431

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


