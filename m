Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194429;
	b=SUW/R0Aal3P0tPkyVISKAzJ1PTBbnRhLwW8hFjdRraPvYpLTEnCpzE8HH/3lY4to2PMv
	 UzKFCfgFLYT2CtunQHZHe9VoglUD2JwUS18YfufmgFo8EC4MlMug+sNrNrGZfbPv3g4q8
	 FOXe0rWAj3ZwhMyuY9GPXP6+9cZPo9k3p2HVsUR27C3OHcB3Q+7oN+YVY9rzLzSXJoe6i
	 aV11p59e5zv4SwOt715cLZ8BnvXvPi2IqYIdYAWA0tSpsju1IJpZiEzh2aZ62D3DhHsyP
	 XFCt5YV8NZ6JOwArze/QSb/kVICrGO0yp7mR4rU+BGrUbHFIjks32mouY9Q/CoJZr1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=cbnXcfODA0xeoHE0MNVfkwAIvfo9eq5LsFNtUi+aHVc=;
	b=dB9fVrKtUJQcG+pG5DuyFeosKYNA8yR8Q29pppnzcnkLLRKztl4yCA9woYr5lpz++nsu
	 jb6j21/3xa1d+6GM/CABJdbzk2M5FpZ2QDSe0JlVX5fLAit2ycv8wPaNsHAiC+hWEazfy
	 vSP5XpB670/wJ7vY9QP0tHU7jVUOBkTszjFyolFRXPQkk+S9lXwtXqYIOMQrxGqFODAHc
	 CfoihovqAEXMMyBOOPDw3xWqh6/8BtlB8V7oFcMllkP7rYlHErkmc0gP5nAAM0DKfAZ+E
	 uJiUGYFMEvDQYw5CMvBgy6Xw5TgeNR9y2Q+SGApMwe3F5XDgFNQ8rNGvBP6Vm9iRm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bYcC3PMC;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65437606A33E
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 06:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65437606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bYcC3PMC
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67dc7eb1442so13579163d50.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 22:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796194427; x=1796799227; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cbnXcfODA0xeoHE0MNVfkwAIvfo9eq5LsFNtUi+aHVc=;
        b=bYcC3PMCAJQfZV6pkllbOQBS2Lr4QYKQ3LJfuecEo7ilFezynG1C/YfI3KW21RcUbg
         GDWCuThM98Ar1qln9F67gfuhmGPRLLxRvZvx90i4OtysPZ118RdFytcqNKyeOGClJsr9
         A2PTySQLZCA31BIlMBagklvlARiTtFuiX0pPU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194427; x=1796799227;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cbnXcfODA0xeoHE0MNVfkwAIvfo9eq5LsFNtUi+aHVc=;
        b=AKUi664rLiIvCO7diQxpf+QYvvqSqzxtNr5/MkzLpcUlolxpNDqdkiy3+YYU405K6t
         NbmccqvsVMdXUGagmqWi30EqyMuHopVbUP5i6nGpUnprEmFmrc6nFNSla/pmxG/Qu7+0
         RK0loTmsEz74GBIFyYhcgxsx9xMyVOwtFWctam8Ic5d70z7CEzogAFWqpmCL3g6I5oyA
         dr9jvVdn14cY40czVjeODs07zqd6/GYZNUj9f21W5h1J+xcv3WM/ZnQ8av3m5Qawv0Yw
         KWnflTPOq+oqRxnBT9FvQpHkmbvN6of5+pDqhADXtFxoUsdtOSgG8e9ff7vV5WE0Qi9h
         0PGQ==
X-Forwarded-Encrypted: i=1; AL+hErHK6ZUgag3tRGlCJ9iF+ZeCfhqfVCSQtxpYLY8f/fFaIGjzSPqsaGMRzf9bhrCwqbsfptuFmuPQ6Z3Wg2EqilM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0NNvi+agTHCo/D7ulVSIgXeibTv8l3IFp88QUGKD4tn7U/oCn
	x/j7l3HVTK5qy/Rx5Y2zZO0IcdDlwTHXt+HUWanj2hnW0LnuSqQZLN7bszvYKxPxlfM=
X-Gm-Gg: AZFdTZcvuJztphi4IFyavWMLbHTpZ8gAc+GrbPGR+/sFtzJZHJUmNRs4LwcEm6ykJ5E
	GWbpVgDo6/Krxu/tgJhu6baOyUuSFKQyH3DhpM713MXayHP3qdXCgAU5/kX6MQzafC4ptgoVESw
	TbXOAm9njzKxjMBuRz/VWSQ9bHv6campcQZ2lQ1Tes3XnWsDCypW7WWGDVJJsP9EPra8U4p1jFY
	VUjQ4+Aq0M5W58YWaGyAKE45t+28VREE+tmiqbdL3OCwdgSXr3vbRS6pKs0o+nwYsLGFbfqmw3T
	J/Yj72U0RHf76LtikPx/OEjA3P6cvIt3rla414F80RJBfYVW3F528sHCjahMK9eRvcOf5Utg7CS
	vSL33fbNwmk0zFdHsQGd0IffXGvjXTlrA8n7a15ldiqJhNmfCHJq0VE+iK6w/4/KANSmKu7AHte
	vZvsdE/wEdOhMM3kmRO30+QkW62uNz7Zeb60UcIVwkqvci1J0QuOguqLzqEHyCNAzHPHaY7huUE
	yA+YLn7yqLVeYZOBJmU56YS9RX4JiiS/qw96LlN2g5aO78vaUOrimskr1cHk1MO4Y1gKBy0Pwe6
	+xtrY9BX6VcCV1YuUNiUrthvFyqJjh6gH4pGKqtMIFiH/QiukDR3FEa0dtVxHGX5VQgdrM1b1pW
	C9kKqp6r03uWvUQz0p2Ie4zzlGQLJDaw4Nu7sWRvn0aaEhEkx2IOG7bjOZO/1+9+mA4/F7u8fpA
	rknYjXkJtGTPzenS4pxG1XdMtqdiq3fMW3RQ3B5UGU2BUF+buRrtFJ9DowffwkzCtm67+Bc70A8
	I0yk//ON/wtDIzu+cGol/IV
X-Received: by 2002:a05:690e:4146:b0:67d:bda2:a4f6 with SMTP id 956f58d0204a3-67df44c4aabmr21244487d50.108.1796194427488;
        Tue, 01 Dec 2026 22:53:47 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33554b5sm17680518d50.13.2026.12.01.22.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:46 -0800 (PST)
Date: Tue, 01 Dec 2026 22:53:44 -0800
Message-ID: <2b8066fe1f98c6063b94de5bf14e926ba13a58e6.1796194107.git.chris@chrisdown.name>
In-Reply-To: <cover.1796194107.git.chris@chrisdown.name>
References: <cover.1796194107.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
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

include/uapi/linux/liveupdate.h documents the errno contract for
/dev/liveupdate and session fds: ENOTTY means "the IOCTL number itself
is not supported at all", and EINVAL means "everything about the IOCTL
was understood, but a field is not correct". luo_ioctl() and
luo_session_ioctl() only keep that promise when the command number
lands inside their ops table. If _IOC_NR(cmd) falls outside it, they
return -EINVAL, but they return -ENOIOCTLCMD (which userspace sees as
ENOTTY) when the number is in the table and the full command does not
match.

This matters most for feature detection. Say a program built against a
newer uAPI calls an ioctl the running kernel does not have yet, such as
LIVEUPDATE_SESSION_GET_NAME on a kernel that predates it. It gets
EINVAL, which is exactly what a known ioctl with a bad argument
returns, so it cannot tell "unsupported" from "I passed something
wrong". A kernel that returns ENOTTY for the same number is
unambiguous.

It also shows up when something probes an fd it did not create, which
session fds allow since they can be passed around (eg. via a service
manager's fd store). Current glibc sends TCGETS2 from isatty() and
tcgetattr(), and its number is outside both tables:

    isatty(luo_fd)                         -> EINVAL
    isatty(session_fd)                     -> EINVAL
    ioctl(session_fd, TCGETS, buf)         -> EINVAL
    ioctl(session_fd, _IO('T', 0x40), buf) -> ENOTTY

Documentation/driver-api/ioctl.rst also says an unknown command should
get -ENOTTY or -ENOIOCTLCMD and that returning -EINVAL there is wrong.

Let's return -ENOIOCTLCMD for out-of-range numbers too, as the in-range
mismatch already does. This does change the errno for a released
interface, but the selftests only expect EINVAL for known commands with
bad arguments, and those still get EINVAL, E2BIG and so on from the
later checks. systemd's fd_get_luo_session_name() already treats ENOTTY
and EINVAL alike when it falls back for a missing GET_NAME, and its
other LUO ioctls only issue commands the kernel knows.

Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/luo_core.c    | 2 +-
 kernel/liveupdate/luo_session.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index a9215eca9e7e..34422b81beaf 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -394,7 +394,7 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 
 	nr = _IOC_NR(cmd);
 	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
-		return -EINVAL;
+		return -ENOIOCTLCMD;
 
 	ucmd.ubuffer = (void __user *)arg;
 	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 1ed914db513d..6ea2d3d36f70 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -414,7 +414,7 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
 
 	nr = _IOC_NR(cmd);
 	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
-		return -EINVAL;
+		return -ENOIOCTLCMD;
 
 	ucmd.ubuffer = (void __user *)arg;
 	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
-- 
2.56.1

