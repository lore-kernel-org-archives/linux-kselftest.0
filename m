Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363869;
	b=CYd/3Qa+mAZehxvIQkXRkPL3U5datTReoKQpY6BIddhIF5YvZeLejAOr0sD863Dv9Osq
	 UGXjI0j8vZkmPaGCOtqkmHjdDjCJ89IXAzjWmvN6b0/WTnr2ry5nIOC7zQA+WV13a7Oyi
	 jtSI9VUB70P5mxMxHc7JtHd8lw5QGBGCc+e4B/RjQMb+yXOGA7TLYwn80NkHPHYbniJQQ
	 QIi/EWWFiR04eODd8Va61T8rHZf4+nDRpXyl67XlwoM2gdKPOHV1X/zUF0ORPVOd3XSKH
	 8Owq9er75Vk7VNCaVaJHaUrk+HcQMoniNbWSyTW5Xom/70m7hMhH0e1K0vleQuA4G3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
	b=3A4ENvYBRXD0c25ONa1ZEshFFQaCgNxLwDOFSx6bKqzCaX7ddUa2CrzWbIzs/RF4Y6uO
	 eUOToj185kkv/boqneYr2ccmXwsitRnsLOVoebsA94XL9fPOoBB46u5D2wr5ZdiAYDK5G
	 W22HrTZFIMHPt9GwwvCcHSuzYSF87tWlaZC5trMQxr6DxbQFnEhnsspzNI4igu/ElKzOG
	 NV2+9malr/YruAskkZbNm6zF2CigOZCgL9GvihtuMpH+lLvAyWv/cGpgqPkTP/HoCgrad
	 Acwq84uwIOIdXKWoEoF0paoDmIoTY8R2MvVfpU5/X/1IQqT3LVkNcO3bC3lj62+P5XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RfGZAT8C;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA19A606A6BB
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 19:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA19A606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RfGZAT8C
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso781362f8f.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363867; x=1797968667; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
        b=RfGZAT8CdyxJ4IgP1cL1WB881gHSHSVlnvkp00lUDonbO1gnW6XBRliq9WVUkqvWd/
         vaWIZyxIywthQghJbg+sZ2jfBuTqaQGqbxF66OHqp9dJ5DluBU/KONNNKUX/K3+3DiRL
         1ztonWvgmx98hrEzPhyKLdUkaHf22hxYqBXIQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363867; x=1797968667;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
        b=JN2BmdYAkwXEJHlSnjURIhFRS7MPEHWpXb4uYqopnWNV4DzAhbRcUVG2oQlQb3qg+x
         1sXCIr8LfkTWqOW2WqAXW/b6i1GLgY09rWjvd5VLMFlZPPL8TdrAccsgwWdoZ5/Doyvy
         hwVGe5y4HSi+YCFObH1nsHU3hwTBmDGqM9pgXFreqgLVhsQo7VsdAYnx+ayabwTdizYi
         oANqxHPpZiCwjJrPfV4Tgo2Vzsbpq7QECdkRfRoSesdgR45wu44hv2x4Hsmn1IV3Op+r
         2xpDWBMLWg3QABIj+YzlUQrQu8UjS8UZjYMv8+JhZgx+IrMzgLelYgsDkJg3HDZUYDhl
         eweQ==
X-Forwarded-Encrypted: i=1; AL+hErEChOuAc72tErWwMJb1i3w/gjZz+6gm6TwCaaBdccetKaS/FOIacc2P1Fw9cDnuXRnnUGUDuWBl3OQ/1g8CTow=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXKscax5XdYpybWta17kUNC2jakORWYCvxiA7wQMpo6UzRQ5Ky
	V1jk36oCI9Hcvg47Q6iV59felw3p6iHcw5ZNg2dgZsQVKUdLXcV/VO5gA857KGAzOrg=
X-Gm-Gg: AZFdTZcsjMh1NXM0/tnmvsRSlo/a8C2NjhnVeHa/5Kinc9FRq6M2KSJ2VDdnUU/GLlw
	YegillOVdZtjoX79O4SYsiA1dn6bXbIriK043K2Zv5sgOtHY1POt4DMDhBbfFDzb6vf/+9pq9Ng
	YSsmYlJ1qC5hjDOZ/zlcz7kpPrkqNJdcLWxb4lFbhPd2yVU1nR3vIV3v4xgkPNmZKRuc2lUxRHh
	6gWDgo0DcMapEd9z92+pMa6EPEanZYoRShKypydYz2q5nmhrwklDhk8FDlHFX1gBm+YaMCfLdjT
	d2QjkOTcpJrp+BUCMVGbomYSA+JCMUC1waZGdF8dIBRYZT04Icotps06aSYwPuOBVnqMFwJmIKB
	OwT0vLFJRSFAeo8scP10IpymMUCEHntDMTYcxiSL9blHYA6A2c9/u23AOOAJYOWbFdLRAwEkiq9
	gTTnF08NPxohw4Te5+9YNq3BsH96Qz3QuGtmh7V4SUq8ZesWndN2RII3U0VxOgBFtcMNtzpmGOj
	6v/w7538iqHI3vJHXHEBI9LytWblOzXw2jLU7xbZRBTPVxQlc1jz0nA6B7yf0mRUVaBAmxHgId8
	TsGEGVQtIcgRRP1mKRKaD7gCfFan35agUWq1a6d/bPLf3QgECMRQDUczZH+8JtMmzFvsd3J1iXI
	S90a2kYhF/FqOZoA9ZQ0LKVM88Y1NtbhAxXYVV+yLlWYhAeGptXZaLrtN0N5WraVdZnM7pUqVVD
	nrfdfjrSNikPEIdOlpzYoTAmno3StfYYiKt69PnttuakSuFwBrCNyHLxXJ0IPMQNKYFEyWWXoI1
	m7iDyoFimBb7DQKhkjypbVVc0xs8Vklxd59AS8KrGA=
X-Received: by 2002:a05:6000:4508:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4e905ca94bbmr5203353f8f.22.1797363867320;
        Tue, 15 Dec 2026 11:44:27 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848b205sm563228f8f.1.2026.12.15.11.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:26 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:24 +0000
Message-ID: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 3/4] docs: netconsole: document console_name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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

Say that each target has a console of its own, called netcons_<index>,
and list console_name in the target parameter table as the way to find
the console of a target.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/networking/netconsole.rst | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/networking/netconsole.rst b/Documentation/networking/netconsole.rst
index 82b5d169d200..efb1ed6eff40 100644
--- a/Documentation/networking/netconsole.rst
+++ b/Documentation/networking/netconsole.rst
@@ -141,6 +141,7 @@ The interface exposes these parameters of a netconsole target to userspace:
 	transmit_errors       Number of packet send errors      (read-only)
 	ratelimit_interval_ms Rate limit interval, milliseconds (read-write)
 	ratelimit_burst       Messages allowed per interval     (read-write)
+	console_name          Name of this target's console     (read-only)
 	===================== ================================= ============
 
 local_ip is optional: if it is left unset, netconsole derives a source
@@ -148,6 +149,13 @@ address from the egress interface when the target is enabled. Writing any
 value to it, including 0.0.0.0, uses that value verbatim and disables the
 automatic selection.
 
+Each enabled target registers a console of its own, which /proc/consoles
+lists as `netcons_<index>`. The index has nothing to do with the name of the
+target, so read console_name to find the console of a target::
+
+ cat console_name
+ netcons_1
+
 The "enabled" attribute is also used to control whether the parameters of
 a target can be updated or not -- you can modify the parameters of only
 disabled targets (i.e. if "enabled" is 0). The two rate limit parameters
-- 
2.56.1

