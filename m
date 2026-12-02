Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185941;
	b=b9PMdlsEHfvJx/7Ub9EoVpVfOF+9r4AWFWRN8NqqcysNQMnThV6Iu/qX6iBmgY287MI6
	 vEpb90ljv1mHU7m5dgeV88Sw6mUcem8x7wkD5zUBJmeG7HBVTqz1Ete1x7AoqrzDtf2F6
	 8vOnyztZodxeJxD0FKavVGJJmxlXrl28W1MFQuWEXiVc39rrcjOH6jTQQGpVbqhdAdlkl
	 JsC3zuz4tdkSCgqPX3jDMwerJmZA6ZIxwhal2erWw5Yvro26MUaUR0euVn6qrShMW+9up
	 NwpAh/GVciJXPz10IRPTYgnruUheUwcDEc1T6/1QhS+L/ceYB2nHJTa18fZL0rYhgeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6U0TM4SNublGvdGFRTsgEdHGQj68n9FP0Hlxu35WdaQ=;
	b=fngFu2yDJOMmqYRTHtCoMFn8Sed7KvhB/nuY+T1oFptAeOo6jRpRPBviqc91/BzAJBGa
	 VtxJqAA4TvgqSB5yRYf8zYHvR5LCEExG5mlIH9ih+2TWeURtpyYsXwacXSEnpLTE8cfOx
	 iV04RB7jBsK0CqwFz0JmkSxid4jf1eP9rmwxJNkjf1Tn+IaMJYW5EBetzI11PCYPNPwRv
	 jl1PmY0WlGuo9W2aYLDO0yNE7SSVoj1iXgtVW3gBStmnxjLYGAwEXe8Fcmku7SZgcAqiq
	 +GcScabngi/QYU/sFw5R7+dvzrOLfMAUJnQD03jvLU2va7kvmcvMTbMfNc/kpKJv1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=SutZbaYN;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094AC60A2613
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 04:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094AC60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=SutZbaYN
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so365382eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 20:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185940; x=1796790740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6U0TM4SNublGvdGFRTsgEdHGQj68n9FP0Hlxu35WdaQ=;
        b=SutZbaYNuuEyEF3BCFy03q4DVOVXXF96356MfVdl1PSjX2Y0YaIqVl3wL2z/5pO4OU
         LtK0r4nRLu6F7HMscAKpl9dfb/S/3zJAnae/VU0FXsS9SMYVpanjlpTsr+DUi45m7hGr
         cqTZ+vIS3rAqoFay82QUtLPe5DS4oehvo1Gj5xJ7KlRSjYCukS01xVYUiN3nKOaMpiex
         SFR7GjPHePuUnfz0LBlm3lo2Wt89E9+PrtxzXZSW0cgi36e5PKTeajhg7e/YYicu4CuZ
         Jm1EbM8qhGRCHdBQXyI9tPydCZ8+qmr8GeMw9Gvp0PsjVw7R4psVK+XNQ1ma5lZS1afz
         09mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185940; x=1796790740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6U0TM4SNublGvdGFRTsgEdHGQj68n9FP0Hlxu35WdaQ=;
        b=gIQWM6H/m5bpYhSEEof55ah66LbIlSLbxa9OL5b+eDVmrFVu9ILwAceANpd8qH+clb
         F5Pf6vDe6KD7Xv9w0RgciqAwgfsJQjFL4m/I/rjodTlJs+eeY1kthq3926VB5T958fRF
         JABk1vLlVlXhix5is7jsAl0KpMZzyKthueKMRaCC7mnWbL1IOp5HTtc4VZVbL25a7fdu
         j//udLF89dK6BYWHAN0KoL+hXbBvsb8qs0jccccp0P7pZ9gWc24yfSSB67phpORfXmXL
         Pfhw64JJoUT+qy8RtCMCafhHMAD6VioPC5WFA2QRh+griYWvUzS95NzIJTFWrC10Fdvs
         aePQ==
X-Forwarded-Encrypted: i=1; AL+hErEwRqHNe6CgSYN7j0NDtNIDXgHoBnyG7XmUUxsjmb9N+ZgElAOGx9aV0wL1ZWgm0o3Y7EAKpCWwQFBhnbpxbzg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wRdQlQe40vOsIxFR+uroF0tUX7zOdHPzjnSn4iwD9Mm+4xZeb
	UcDA/k4ZhD9m5CFTpNC3DkYPliBzspDeVJ8cCREfrYQtkEozVPORk+sXOY/WBu/hYxc=
X-Gm-Gg: AZFdTZfQfzB444usmYecta0SERG2D6W1+iFvgJsiwv6e9/CN5etfyNo3hv1drWMANRR
	hyZ2O1i38KA1QnROK1NZOIBw6hrQCEf78eKN29UnpHpOUhdHLG0DP7QN5qElC3A+F59XkMImn3G
	V9BEybyi/hJx/Insrn0oSvnqaa2NZpCcmmw2vY6Bk5cRsOpMcZJ3izb4ryxE3R0rlqUSB+PFduM
	mp5f4e95KGg/GsQUFRjY3AaIXDLpB8xHADOwzQDdUku9mJUE37nFOpr85DJD//B8+Zv4OrkNqJa
	hDhBeqAfrnyF38NEmKQWLlzjrILv/RiZ6uwmK61P9uBMkRnLwMVvhh5orjm7KuS5pvxYH13fBi2
	MFa/GYjlVS81tcW2J3ad7kKLf8SbM9Hv7YyXWrlPnWjjdD1laMRd0NUOeZfZb+sOmnvcjrlbRFS
	BImXPpziSDcbkBFM/eYZ3Lh9GsGKXD1dN+suuiI7kLpxqYhgst2HofXaKKD8jXNYEjv/f4UY/QJ
	RrtHCAOi+c0aS2Ub0EutWOLtIjEflWdMDkAla38rvDn8sundEmnLmRkGWgUBiPKg9dONZc9Lejq
	QSYQjo2N15MYZM52YkIGkE0kuHggswGW9qW7SxlnCV5WSWKzv0XiKfH1hiXmvyhDdC0/fEKubx7
	DdzO1J+56HGyxZI2Skza1J6e7THM=
X-Received: by 2002:a05:7300:d108:b0:386:c6dd:2616 with SMTP id 5a478bee46e88-386c6dd29ffmr24010425eec.41.1796185940165;
        Tue, 01 Dec 2026 20:32:20 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:19 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v6 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Wed,  2 Dec 2026 04:31:58 +0000
Message-ID: <20261202043200.286260-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl finds
no AMT maintainer for include/net/amt.h, include/uapi/linux/amt.h or
tools/testing/selftests/net/amt.sh. Add the headers, and a glob for
amt.sh and the new amt_*.sh scripts.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36..067271943 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1506,6 +1506,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
