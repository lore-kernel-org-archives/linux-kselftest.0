Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049482;
	b=CjBgfdI7DqR3VixiLuvuNWDPW7gAllo+SXzRvkwu8E4OYoG1eK2cKvdENA9i16/U92Zu
	 8kNCGFcykffTST2zYTInXYSkRa2vsqSbrUHOQR0NsrByo6nB52Kr412NMwTI7xSdfPjrp
	 ImYCAruBx2Ygn8mVSCBXhxZ4FMbNQKtAdctvK8fZv8mRjWQM9N0TxNffK0rSCMp81szme
	 jwTAYOiWCK3YJayU3pF/+rl5mXWXWWT1txyBHOHQpN4MK8+HdOIYqT6JehIXRO/+0oICr
	 g5m54MVLoF4oG/+jRoU3PstINax9dAVYxscdd8jyzljZNH1YKCYuUjxp1J6q8hH39yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049482;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=UPzhKsi7ZGCUJdpQPZay4XXFJbIl3oNA1qV0ehEcwDU=;
	b=CspZqs+6OEXSIQez0fZrDwWh/6oFlBGi9CLjpBRkIBC5n8jiQsVZBUinI6ZH9LWG85dQ
	 HbpL58pt1eUTbCdbUixEuV/k3yob9Pr7HQQTv6PMQgcO54uKG4QDATxiiKfmpjDtBJksz
	 iURlbSbz7O3X756H8nJaQbal9y9v3yjD0sjVIioKXVwfQ4Ilsp8427UAH5tkItsNY07JP
	 xbeF+tNILK1FwS6agv8mFNyC+GslhdcAAczbY+iFu341anESSN84oiXTYdBf1IfvN35Ei
	 YMfW52xbQL2bssDnVv9XABawms/UvNEGao7BUKnNFuFrKbR+etDaB9kedCxHFS2QArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fndyHRqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC63C606A333;
	Wed, 23 Dec 2026 18:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fndyHRqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7A721F000DB;
	Wed, 23 Dec 2026 18:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049482;
	bh=UPzhKsi7ZGCUJdpQPZay4XXFJbIl3oNA1qV0ehEcwDU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fndyHRqwIktryd/Ad2DRSDCrs5PTX5BvuPu1KcF4tvZjizZr3Qo0zrtIxnaU31lig
	 wZvd4M+fgzS19wPMbacHPuZoLV4luz69jMZ+8X5OPsVr/WO76VMXMVLjfShbAPiCtJ
	 wTnZZoUb0xC7Y7ogLO5nVmWBHKvSflD3pPufEJvisJyXjEEyyi0ovtg/tzmNtFtPhQ
	 HRWDBkkGJglOknRQIPSrFkqWei5+P7/jlqPr9OAqLzq6pYcjzRq2pfS8QT/IrP7Xp0
	 4ZTfu9lbvgWqTeDfeOr9NeSmdQ/xpNPuqr7g9/VcSc8Uxn6B2XK/bFdi5DD5zehYrV
	 7c0uuSWA9epMg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB673808236;
	Wed, 23 Dec 2026 18:11:22 +0000 (UTC)
Subject: Re: [GIT PULL] kunit next update for Linux 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <904b2bbb-6797-4ff7-8e5a-c55f9074ef02@linuxfoundation.org>
References: <904b2bbb-6797-4ff7-8e5a-c55f9074ef02@linuxfoundation.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <904b2bbb-6797-4ff7-8e5a-c55f9074ef02@linuxfoundation.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/shuah/linux-kselftest tags/linux_kselftest-kunit-7.5-rc1
X-PR-Tracked-Commit-Id: 79cffdf134300a8c0e95e26224691263477b5f15
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 10f06f64f14b5dd0e1df9b01104b24c7406f004e
Message-Id: <179804948118.1843238.1606290344809749474.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 18:11:21 +0000
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, shuah <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, David Gow <david@davidgow.net>, Brendan Higgins <brendan.higgins@linux.dev>, Rae Moar <raemoar63@gmail.com>, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 13:01:57 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/shuah/linux-kselftest tags/linux_kselftest-kunit-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/10f06f64f14b5dd0e1df9b01104b24c7406f004e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
