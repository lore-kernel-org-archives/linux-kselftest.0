Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251485;
	b=vgvqakdvzwH7yS6yVR1HTO3rcEInxSn5AWwrW7HtSSaJsgo5YqObWxk+AggFTpviJhH2
	 ONwFRJIz+VflzSAb9J2aMClnNnNGhQsrMEwIYEKagoQnadfWDLfVx6kBFiRHp1xVDz38y
	 IgHXy3Nqz77XrwHDVU8szFA/Laqwt+cx36U4529svr7kQ/6MaMW3nDeTPpAyFJWPUDzMU
	 0gTeI74X0IUkCU4Ic8cmMdJrS0DIQ4n/RijauxD74UVkdYvmCu21LezIv3trKgZLuo1k7
	 NxI4roev2PPiZl8psMJgKKD+DpRCAOHsPoYb3T+5pU09Qh4sQZVlJeh3c4UOAljng3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=nzG0CPlwBpHedLYUs20v8fXRMUKwvMXzFXLxHjLqKOw=;
	b=THcAFAhvuQAmKlb830bkdvbfJMMXUK5uI08jEuRvJE3L3Lqm2+7ylhXOlx0/TTzelzYn
	 VtTUodMI0iqR6rmNs4LN4+PXLN2CasKLn+BKfEusUhUg8vpW3sCkV7nTBDFQdVUD2UKzS
	 f5H1Dc4krcX61VNL6CLSq0R+cRA+dBtsDsbAOBafqSek2jU6kOkTM3RWDalU7B2G+44Rk
	 2FztQbFmfjRVVTakSCWr+15J8swTn51Z6HmqFtph3YGwDgacuEfSDkuVuH3znvxE1f5qe
	 UAYFlVfCGOJH5qcT222MZxk1oTIKGKqc41yTHWmezv+q2qQMd+QaPlNWeetyGWoE78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=V+hbV8Lg;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE34606A333
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 22:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE34606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=V+hbV8Lg
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67990a45e02so14196033d50.3
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 14:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251484; x=1796856284; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nzG0CPlwBpHedLYUs20v8fXRMUKwvMXzFXLxHjLqKOw=;
        b=V+hbV8LgF39FA86RkJjdS6SYZe6j4y8lxaeNvcwLFEB1BFZxKQhnMlnC0fSoyyzPhS
         tmMujhKF7e+M+rulazW/SZ8HC/hHbJR/wnx0HYogQLfDTS1n8bA1oUyC5YPjJ95o5WB5
         XUVgaC+lbTv0egMYCAtA4Aa129njvYD3I2GQA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251484; x=1796856284;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzG0CPlwBpHedLYUs20v8fXRMUKwvMXzFXLxHjLqKOw=;
        b=by9OOacO59qAX41Z20nN4brOzddwY3gJeLtIr+mL7PKtUwtufUjVjhuNk12HqRGFIv
         78dh7BCPXupLmxD1xXX7BGNsZVwcSfM811uFSrLEKaEACkySlao6UvJROQaqmb3v/64F
         xUXQ6yPRZdZe3pFp1uAz3nEN3TaYc3Okis3Rik5Z687q2GVZfTssbwHMIj8mElDEfgT6
         jE6hIfKR0do+52JZuWeLura9i05kJU2/sy/AkrulxCTwb+Nby2I9LfiN/PHTs4nqgfqU
         ErauJeDiyaJLI5LzraITL0+H8CaZHgVFgi3iZhVOihBkmHJqPTZVO7K5ym5HPOO9JNWb
         BfZg==
X-Forwarded-Encrypted: i=1; AL+hErEovM8OJFljMb/mb+k9+JFf0BtdjilUk5sCcGcIHDyZCkYnI3mhtdyDoBPBYFKy41TWJ8BUrS41pIKNhdpZoWc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+txxTZu0QJHNFqjhPt3rz1FSHmXysWY+PD4kivy2r0XHYWYZRd
	pIBm1hQBReTGWcDZjEEzmz5fOPnLDYoYLwvtgKMlLKHRtDmFdLyIjQh13MUYIZFdj4E=
X-Gm-Gg: AZFdTZfE2PDnI3Lk/alYgnwi8kaXfdwHsQPThfHl2pfBSz23qm3wpQyiyRPcCEXdc4i
	Dl5QtSIg0jJtcKUyK6Sk31HsT0Z8v9aDNPoRlIGKnL+USR0dam2zlS/mqOlPyJtdWYxJ3Sn3i37
	AMSzdyWT3phpFnKVnLQNi/Rw6h3g948T3nRf2qJNQEzlpEe6oirSaT31+slxMn5fa88/wQnbXhN
	uKbL5RMXN+pbheVr5yPCT6wLhlETHc6VRTkhda5Jfrlp8c4M0uALyuubYzhE+U0HQv+8KUjp/BE
	XFUAIDkUkR7J29cGvDRJ6RQFCAI/XwOSzERP5lcS00p1DiY0yaun2DyKnGK+y5KyRrWfemE6FdZ
	mDWDtukHMo55eSqshUscmn6gZtFvk3+5o5rgDaVUO4B1HsQsMQenAJg2M7dDHn3R6JZnajLHhfW
	sakXnVVEL/ZbUp8LIQ06uofCTLLVYzOOt+rsj2KUw9O04cciloOgKmQ5JrUAjEXp7GINoEGOV1w
	elpVIwMJkm93kQWzMjPPZ87Oe0S4GyU8KhFlvQ5ykG1eVN/0XJ5Zo0WWCDB9ohutHvBt8BtuTPr
	9wjwgFK6yoTUEhhPyAWhN4NvEa7lUMAkdvFTiPKc9WNgMuw/vhTJ3C0n/3F3E0mURty9eepoMm3
	6m+62JQuHXfnMe22L2YYGjeUbTfuM+2xpeG+BLfRZoeiWqOfwBfkS0haI/6L2t2Pk32XjkdA7u2
	HEEkQHAgi/PSop2w679xlc3r/TFS633Gwk9bxt7qyRvBGGAIhtGNvMtkxzLLNgrJlIwUwWB1AV6
	vDNhUGXkDOCZJGmzKdSFXE=
X-Received: by 2002:a05:690e:bc6:b0:67b:e31d:6eec with SMTP id 956f58d0204a3-67df43f2fe8mr21330084d50.29.1796251483871;
        Wed, 02 Dec 2026 14:44:43 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3394796sm18831967d50.17.2026.12.02.14.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:43 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:40 -0800
Message-ID: <be1e122ea04dc0eef367f448f24995f1710239e3.1796251200.git.chris@chrisdown.name>
In-Reply-To: <cover.1796251200.git.chris@chrisdown.name>
References: <cover.1796251200.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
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
Reviewed-by: Pratyush Yadav <pratyush@kernel.org>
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

