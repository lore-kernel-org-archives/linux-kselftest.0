Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544806;
	b=4ZK/j4hY/VWtk3a8UXtRao4jsJijbdWdNKMiCIVp6wKtY7iS1l+JZ8BOI+9Ykusl6V4R
	 JXQviKfvLb+MMmYfKObHVux2KFtjXMZ3dylG80N837cQcbBDMAALV/BejpeV+O3uVjdGv
	 XUIL7lpTX69vplEDf89IVsnGP+Q2ZfDM9FGD/sLtE1KVnZNwnVLn6M4UJpfaV456PkZd7
	 balegMqPeaGdwpjzOtqLe6zEmjp09w9KhH8nlFP56axBUOslWOg5qUapjscOVkzgE9ntL
	 +ME93GUNhgR2eQrck6DUJEoscIR9HlYPWzLMdPb1dPoDAMsGgWXpdrNY4YoxjCgXrew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LOEKLBMsMl/kAeiYj/rSY/EnWSTnztUABto+gH207l0=;
	b=ZC9ss82TgZIiene0jrKvSSWv6WQgU+D+yuk30SYtKXULH1UCERe+/XBI6zr0IflNr0P0
	 +3XeAD4g6WDW2mLgItFRYppERiyRn0c3V+rKJo7aleUVqyPan9dpWe6hgwKHXlRbfQSAB
	 OL1iXHE5sbJ2oOe5UuIi8+bPDCeGWYnVQf2pzM0Y5XFWsk8KR5XGtHVW/lXcWBQFtIyEN
	 NHRcrMBnaRdkae5UzZUkocXAOfr2IMH0Fm3JvIcU29mYT1s4YoaPux6OOEEwYFQGnON42
	 vIW8d1x5fPUFAh/kfmjy/NHBbqGh1SdHrHO357OCoawuN26Z8M/8PvZ5J7l79wa0U7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VopSnG0O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D29606A32F;
	Thu, 17 Dec 2026 22:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VopSnG0O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A33A1F000DB;
	Thu, 17 Dec 2026 22:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544806;
	bh=LOEKLBMsMl/kAeiYj/rSY/EnWSTnztUABto+gH207l0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VopSnG0OyxQLiSmiJpM9OC4fmLD7fEeSbNWMUUPwSZ6BVAIWCE9e1YAHMRZdO22XC
	 xxbWOgc+xYH3WXoX6ECnxiJMTXzWOnncsoMmRDN/yJor3awyiS5l/9vTRMXxIanIBy
	 aWSP+gSAvC2zbtWrbOf9kH4iBUncjNtD/i5EvPAAuRll5cNGbOHG3Bmrc9KnTZgCXw
	 6VDMYfyT4cCeIXMSKrdTS/liaB2hQMvwwFA6EqtsIK5NhPdNc0nkqozXv1mMZHY0Iw
	 fWgz/Di5gOy5BOoRbLELrDfovHfM8RqJ6qR2cXGFwjJpPfXUhJPykwxoRLZIyRTnY8
	 2ozgOB5QWVXuQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBC4380823D;
	Thu, 17 Dec 2026 22:00:06 +0000 (UTC)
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
Subject: Re: [PATCH] selftests: bonding: fix shebang of
 bond-break-lacpdu-tx.sh
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179754480524.737902.16106999323654213912.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 22:00:05 +0000
References: <20261211053509.544014-1-wangyan01@kylinos.cn>
In-Reply-To: <20261211053509.544014-1-wangyan01@kylinos.cn>
To: Wang Yan <wangyan01@kylinos.cn>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 hangbin.liu@linux.dev, przemyslaw.kitszel@intel.com, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 13:35:09 +0800 you wrote:
> bond-break-lacpdu-tx.sh declares '#!/bin/sh' but uses two bash-only
> features: it sources net/forwarding/lib.sh (which uses 'declare -A')
> and uses the '&>' redirection. When /bin/sh is dash, 'source' is not
> a builtin (dash only supports the POSIX '.' command), so loading the
> library fails; in addition, dash parses '&>' as a background command
> followed by a redirection, making the test's 'if' condition always
> true and the test falsely report PASS. Change the shebang to
> '#!/bin/bash', consistent with the ten other scripts in the same
> directory that source the same library.
> 
> [...]

Here is the summary with links:
  - selftests: bonding: fix shebang of bond-break-lacpdu-tx.sh
    https://git.kernel.org/netdev/net-next/c/4ff805cf4b87

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


