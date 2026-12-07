Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659440;
	b=0lOZ1ea5yxOa3IsOaZLELx67TfjJQmImIxGOnKVGVgXNM3QxytbDEVBv9uhmbVygjKET
	 gr1E9lN8+PFCKoj6CXVByCVuilyD2AdRa+mgOIjFgrn+UrNSmcbhIvEdO3P9BUSrnS4ty
	 WCxeOmq1jIKiZf4HZdxrMZtIWvAonXEL4W/B4s4E6QOM0BYVaPe6a8ydnGzeb7Ij4SSXD
	 VP0LQdP7gWMsmEYL468wk7f+92v0pzVevB6MN5hvdrxJqmIdRR5dMCFL4s58pc5U71wG1
	 TWm0PuYo5QkTk4XOiE8Y+Rxc5NeGeMFvAi1Ghhm/+K6K/JPkqUJMRQyqpCjYCCm11Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/qjzYEbungP1Z31zg6H+Idj9NUDp2ELV2vIUhmxKWXU=;
	b=dRDgRw4qNqNV16GwQF0plFkzqme0adjHIu2Dp8uP3NA73N4hQJ0Pn5+q3NQnBqUlDHOX
	 hwTCawtOUjHV7LftrAYMb/PWn3fYSbqhwPHM1iR31mo5rQcMVVkIfhV6s9XDpCFLl97XJ
	 BoWcX8SZN3CGk3drf8CqLZMHyEcTQpZfzta8Nb+2bU2We3DfxAmfSSp1F4OpPcUO8Jd+l
	 p2bTNFMMq9z3esh/XheqMqGx6LKORCwZFwuuuu8yL9nvHd+ndqSApTS/fLoKiaXL/BXYo
	 0Qg834dOTdQFlHuRMxksYWtPJhY4h/tbqJMygCphMcQnWB4SH0BUFQGj3j2GPZ3UAeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlonOkZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66AF606A32D;
	Mon,  7 Dec 2026 16:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlonOkZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB681F00A1B;
	Mon,  7 Dec 2026 16:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659440;
	bh=/qjzYEbungP1Z31zg6H+Idj9NUDp2ELV2vIUhmxKWXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UlonOkZRsojftfDLor7DIyOzcP+Fr0nXMB/CEQ5o7WJkg9p7rx9AGcHJx2i27nD4R
	 34lvuYNXcR6gSdtfKBvMbblmmL/cTdKfVDVG26ZSk/91Ucvwi1vmbb0h626vRHELOm
	 t1YW/OyvxZ/loc1taI2vSyLvEI3fT76UwlNjhN4cgx4ViuOyjxUXZ52vA4pWjZXBF2
	 jUM03TRCiUNlUwCpwUfsFYxkSTHH8dG+o/8gyz6Kc29JIVg6A2ddrrIQfJlsn9sM2C
	 bjT5sKLsKeVED+L3oaVTq/SV5uCq873FM6qgUXKBINDSWfLSkUe+bMhhwAtORaHmQx
	 /uN1voFujCo7A==
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	Shuah Khan <shuah@kernel.org>,
	kexec@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/liveupdate: include <termios.h> for TCGETS
Date: Mon,  7 Dec 2026 18:03:54 +0200
Message-ID: <179665942744.3557154.17983157234918584170.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204123303.3067471-1-sashal@kernel.org>
References: <20261204123303.3067471-1-sashal@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Fri, 04 Dec 2026 07:33:03 -0500, Sasha Levin wrote:
> The unknown_ioctl_number test passes TCGETS to a session fd. On powerpc
> TCGETS is _IOR('t', 19, struct termios), and nothing that liveupdate.c
> includes declares struct termios, so the test does not build there:
> 
>   liveupdate.c:560:37: error: invalid application of 'sizeof' to
>     incomplete type 'struct termios'
> 
> [...]

Applied to all branch of liveupdate/linux.git tree, thanks!

[1/1] selftests/liveupdate: include <termios.h> for TCGETS
      commit: a478b8f3ad4a31ae8b4e1d97f13768cf82e3e56e

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: all

--
Sincerely yours,
Mike.

