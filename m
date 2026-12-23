Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049485;
	b=ruzqF9hQOjnANPoqTC2JueSpRJcoa9eEloT9cxioq/DGKLgECH4BxSI0xBqS5MuRT/Xa
	 6VpTliBtGH3Rgt77h+AY975EBxJbJ5hvP/YOQIRnsunhAwp9U7qyIujwegPebcZ5dFxuR
	 VU9tyguqW1ypdXjiX6Wwz/NRkkyugDBLlkk+qOQ8kRcctZ574t5k17l3ptf511UNpt1iT
	 HwwGsbBCx4t4XDbPVqhdiUHzjxQGEjxAooqHzocLFxQAu5qlO+eVvPVLEeXVnkUW6CcX0
	 +mYaJIpB3vv9IVwjrlYI98qtEgY/zRO9w/j9TAASDyXkVe0a6eeagC4TFkz1NGdcuMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049485;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=AN/jcWPDzIt1EkiIOtqgXQ5zFq1hZkFksUkXaHJ6xD0=;
	b=sx+pXREPwwB2AYAyXld8T5q+IC4rGGyubOL+MmMG7f8WuU5/8LXh2Mio6w1wpZ2axkDE
	 4I6UCPBEvP2yfaNrRitJioEG6mMcHX8zKbP5hYFZD76PjtEOqzDeatVEIEPX4amGgrg46
	 iLa/Pf/KYdC3qhwfME1X2ahWMR/hyxfx+JnHHwxYCQLd1uIzwm1Q2KmgT18fs2VqsHPvc
	 ZuUMyfSXxGrQIrtlENN/XrdWkUBnKQ8jakeHlG+uLfTs6LuiJgCEww7bCRUDR4cqcxWvi
	 GmqcjGg6fU7BpNZFq+BFzi5UNxdYKqHCqzal8PKpCVuO+butOU8Q8gI/vVH1/2sWnRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gLelo7v/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA71606A334;
	Wed, 23 Dec 2026 18:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLelo7v/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A3D41F000D9;
	Wed, 23 Dec 2026 18:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049485;
	bh=AN/jcWPDzIt1EkiIOtqgXQ5zFq1hZkFksUkXaHJ6xD0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=gLelo7v/LooV7bB+QGgw6pMljcAge7YrzoQeWqFk2a/1H1MuM9o4xf9IvNaBlAOVy
	 Io1qvaJiPeMOxlkxX54QoIJ2m+0zjFT1Y2pCp/DB5eQV7mfT2+V/MNtSwsyZLWm/A+
	 dMWAteO3/Yh45AuLqTda8DA7/fZzjqPP91R8ELiXK1z5U4xgm1uiaLwRWvo12AWaQ9
	 KTf9ndQAs+WVh9DHWg2oc9a0clOFY625vWNQtUQ0aXgFAIn0MYc2T1auo02cAApXu3
	 UB1uSVG8W7d3GYaQZJ8LSPLXEHAcckvQV7s38BOK3DAlQdBJa7V2c7iGHxwjw6Sqk9
	 aehJ3bKpcULIQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB403808236;
	Wed, 23 Dec 2026 18:11:25 +0000 (UTC)
Subject: Re: [GIT PULL] kselftest next update for Linux 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <9f46079d-7c06-4583-b01b-116dfb017bc3@linuxfoundation.org>
References: <9f46079d-7c06-4583-b01b-116dfb017bc3@linuxfoundation.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <9f46079d-7c06-4583-b01b-116dfb017bc3@linuxfoundation.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/shuah/linux-kselftest tags/linux_kselftest-next-7.5-rc1
X-PR-Tracked-Commit-Id: 1d31c4e963b8e341d86f218b26c75bcd1107b79a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ad1042f8fe42c16cc3370c9de3b45537abc243d3
Message-Id: <179804948415.1843238.15240226443271226967.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 18:11:24 +0000
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Shuah Khan <skhan@linuxfoundation.org>, shuah <shuah@kernel.org>, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 13:13:35 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/shuah/linux-kselftest tags/linux_kselftest-next-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ad1042f8fe42c16cc3370c9de3b45537abc243d3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
