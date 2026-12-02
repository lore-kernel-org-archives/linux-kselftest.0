Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194426;
	b=aMbC09qR7Yt5CC8VBOYiK3FmfkIp5wCbm9EhtMRQuHPddewSJDp3i9vFMmT+HgOqFf9a
	 u1ePIuEgehNx4dbI+xmaK+y5Bi9KdW41odh5erk2TiQqkuVWVRdJziIuFvcJ0P6cphrC9
	 16E9H2tiGvPI3O8V9F6QlIhmyWN1oRVqNOjL4NHUU9EzSUsbp7cxCm1N8z9HBEZokSqfO
	 4k9YsK7eLD2xFuGuKi+SOWGOzh5qcKPLsF+N0LgewlS+LZ8gJgQeweqY8mL1ztDOvTyk7
	 OasAKxUDwoa+ov8rFLXv6Y/W58lQ8ZBdW929kYCDQG9Z4Kt0odmNILiTi5dWB0NhopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
	b=LGYlge6lneNsZ7ET9sYdqOcgQJlG+217vIbZ/jZp3wd+ZKOfIHEl6b1tojbkn20OHOMi
	 hwHa93oAv2gwRMbXcUmVZNk8AFdVQxu0AffosicS8OR585RAp1YN9aMUR8Zz3kQeVqz9m
	 1KctDxs9XO/9upxfw0lF6E7S+44pq1tge9Ay+GMhzAMmm5jjDmwQMbelCG8Y+lJ/beo/s
	 rpj0nMPdnn3MbJZAllgiBAfOtPD7meHGnd62/2tvhPfF8EGiQQu6amZLDhr4SqVUU+Yf4
	 jcdNcie80+9Y0BSd6Q+zlPvxHey5VuwGQM2t9EdVhSOlviX+dVCO5FBhUwYkXaQcjOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Fn5xEW2X;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB69C606A330
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 06:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB69C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Fn5xEW2X
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d26094beso108933217b3.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 22:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796194425; x=1796799225; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
        b=Fn5xEW2XQ18SX+6azb6zjeA3O/Bq1/TGF3kkfnAIXNcxXYYKpALpFmBcGZrCEcEVPK
         kxH0vkTPwZI4LoXVWA/iGwIP1alPKi4YUkQMnT3tHi+R17qmjmkrrOyAo6KRT4uAnD41
         b0T0BmDkQbM4ts+DOqFDQoAeBgTiuM0XmHpYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194425; x=1796799225;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
        b=e2oPCbPwqX3ccNoyzpihtoFKlsHXT2/MgPfrar+TrTZyDPkpGX4J3pbcPHp9uUrsaS
         I5Vjx97ROkPSIb6Q3CHiAg7cNAIs6WWxWWSqkL8gCtBkUHJJUD0ix9FZKw/WQ06sI943
         8wKrm0Jun8cf6WwTQpyFGWv4kpM1UAy74+PN6BYgDhBC7j1nyqZ8LM8MLGdzV+Sk1MXx
         Q8dMH62SlQgiJHTPIbSHmO0Ybd0iqw64WfLFJ1eKnJjbQlVAiRekmxi1zhKqq4L4VCzv
         npUEcq2cdyIliap0e+uqvgM7k//tYD+lQvCYJ4oLqP4F8jC9q4hERVi5H0u4fGXPVFPn
         pVcA==
X-Forwarded-Encrypted: i=1; AL+hErHSrJUH+Z+l3I8+zeuXdqtcph8zXTktJ7EvuIY1z1UmJ20HHAeASHw5GiFDPJJA+ajH7yMkM80xMU+w3h9FfUE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/orikR4O18Ps1fFShZhSOMhNQrMIe2Azr3jnItvYfMuVHuHXW1
	aSEh20xwX5vpTY80D/QS9OyM+ts/4hbLuqlsCqULh3P2Qs+cjoyeljJw2mObHMJoBS4=
X-Gm-Gg: AZFdTZcncPnlbO/9yq13CMIkdQyIT7KE3fT18fUqsiQSiww5oH78EUCzQ0cQu5O/0IC
	iZW09rjekZgH8kMxFcd73bow6UC1efx7zP1n2TmHqm8VcyJD+/oP3Jv4AdhGqZQKkX+k6pCma81
	DQOKfjzJGdOT9Mw/lfQT3tPmc8gWj4XafmOp4K1WJsvWGTWUqaoM93ZcpuaL1MIoMjAh1m/tgIY
	6isBvQg4Nfh5mv9Yw18w+c9gnqMZHmVhGVBOp6/WzN3ojkBvLYTEz0dVBcuRM6gbee/TLZvKsce
	SCmuzKxQN7jVtMutBmQNO7fDFa01XCbFIT9vUVs2IRz5DjLHZ3aSD66T2sITcTsaStzU/ZeBALv
	/gCH8qQWXEcZtEHxPuHz9PtV1/tvTlPneSmbISsdfxhKSP6CAMAEiSQk7Wycr74+exE2fRFSshm
	3rZA4mkvTeRyZTUB2qefhUXHdzeLTwx1H5Zr9SGb3Kg4fE4e0/ep8nGa+QzEWQSVoQjC/3K6KxH
	ZeO5GcVDp99y5ERLjovKi7APJmj0yor0gxf2JaESElUXpukuf3tm/uPtmTBszf7IfklOdNSZ7DH
	A1DehLKIfMRz8RSkC1+OhAYtNxMsLuWCGV+cZZ9N5zqL3xquIf5OokXlkGMQHI5293lwCspPDse
	i+bZNARf55ctEU15OM9zp9RgaFEWehSwjc1QkXx+FsNKBv6LIlKA9Cq5r/Mqf97je21le89yF6g
	2Tm84MamRGR008rcOoNjXkRQliWknttwJIIu/FYFT/8n3HLdSGghFd1s2WtSix3CCKkdSbV50xS
	cipngIDmdjPMDW/N577nCZUfVG/GURXwLR7lha8uhz5
X-Received: by 2002:a05:690c:6182:b0:8a0:76e8:c738 with SMTP id 00721157ae682-8b5201f370cmr174075037b3.0.1796194424885;
        Tue, 01 Dec 2026 22:53:44 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d160sm155862887b3.10.2026.12.01.22.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:44 -0800 (PST)
Date: Tue, 01 Dec 2026 22:53:41 -0800
Message-ID: <cover.1796194107.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

luo_ioctl() and luo_session_ioctl() return -EINVAL for a command number
outside their ops table, but ENOTTY for an in-table number whose full
command does not match. That contradicts the errno contract in
include/uapi/linux/liveupdate.h, and it means a program cannot tell an
ioctl the kernel does not have from a known ioctl with a bad argument.
It also makes isatty() on a LUO fd fail with EINVAL instead of ENOTTY.

Patch 1 returns -ENOIOCTLCMD for out-of-range numbers too. Patch 2 adds
a selftest for it.

Chris Down (2):
  liveupdate: Return -ENOTTY for unknown ioctl numbers
  selftests/liveupdate: Test ENOTTY for unknown ioctl numbers

 kernel/liveupdate/luo_core.c                  |  2 +-
 kernel/liveupdate/luo_session.c               |  2 +-
 .../testing/selftests/liveupdate/liveupdate.c | 35 +++++++++++++++++++
 3 files changed, 37 insertions(+), 2 deletions(-)


base-commit: ec459d99ed222228b3d601818fd1e24822a450d6
-- 
2.56.1

