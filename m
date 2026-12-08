Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711016;
	b=ZnuCjwM2q/3qoyanB0wKTcMMCYiLMneWV+5dp50t/5YkyIaLrB/0r/Tt88BxMza9ffwy
	 wZ0YrLTsbpTSJl5z6aiOGwWZtpXbF57s2SvZGKLGVtrZEvyoBmzUzaodxLunR+HvNR+zx
	 chXBxlw0nTGs05B0jE3tc/YP8e0idRTM6Kg7MxBgUrz1IxfunP9F7ayBPzQYJjweB5UfS
	 +/doUwVLL9hiQFCxRIl7t57XPL+gDfZ8tu3FHdC8u9pTos9Ryh3G5XX95dXr/XwGdJNfp
	 Ils+Nu8mRZOY4ok3T1GVVPki13wRiYVFZHA8VhqzBWHKlO2dd7UHen0wRo1cBmoPxVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
	b=sSODs/sZgUesYXmacPZaDnGKFE8+MmauZdeZ7Go/FhrUY7XFMgtjYWbO8ris3g9KdBjB
	 3nNS6YgaoOlBRv1P/J1FR66PIkzUW9Lu48o/PAlKd3Hk22bIV+uYYjuJEbEK8TWpkDzhl
	 IBM76icLi/dPPxtel6VB3VMBs2/i78zfZuRkIKKx7lYydDM41ZHwvCNLJkLxOe3WeIMjB
	 A5Y4JA+t0bmPlLacwIt1vhW1URNZuMjlt6Hq0pLpoAejElM3ZGSj3vFBXxi18E9/+eYJT
	 tgyBVdoEK/bEWdeoFcS9CMcBBHSfBXDpbPtsqlRT1hMikjWAHvNL6e0lx92zfpaRiAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KzLhLd5A;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B30606A339
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 06:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B30606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KzLhLd5A
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dabd38cdfso3850869d50.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 22:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711015; x=1797315815; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
        b=KzLhLd5AsSv1JJ9e29CH9arVti3dvq48NfMLl9vBr3aG6gNf44f5oyERGxgN3eUQQC
         8YR1MuYFHHsZOlozY7Yp+mMFyDfYRFjxhKtOTHZygSsqfBa0XOOfOfwvomLJpwQb+kWR
         tv8Gm3O6FYdp2EsnPxo1rXjRxs7ZJMIjs/+3A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711015; x=1797315815;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
        b=bkqCFEUlmuX3was4rK838mlYj6tR3YFHNYaw7RNbkpZ8zd/NFmRa44YfRLJsim23U+
         /iZSvW7t5WGW89WPv4qjuylMcV6ek161ogQDrraVtfPFJDD5oZ2341PRGkg2tsmxqKhJ
         Fj2UrJUxUAxYLiPe5kpvo4WOX5zHDvwCz7AWcF+8OL4YaSfGWCgA16WAu5BszJ+EMamn
         Xj34kKFHaFoILJ1L11vmV9ieAJLjHAvXf9XeD/1TvnmJWNrJfClzHA1CThKd7HUc+io6
         FrOlefmQbU2mPxUj5CfECNHZNzj2ZiOR4MbABS6OellSUOO4l2q2RLu6oG3FbAbVtsOH
         UmXQ==
X-Forwarded-Encrypted: i=1; AL+hErHRAf3Z0UwBY3UDHuQx28Yq9I4Ef6PTCAnMWCRViFAEPn6nkp4agKceQYhEilC0WMSacuKJj8KYdnv3uIivTSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uENhVQQ3PWDtSOJDGOSOlwBw3e+93BY3Ww9Sw39IboFluCOWSYG
	idevK1SGFOufdQzYI6GZBMiOoZFylJhVlfQn+rFuzQBrBiIojSchxft2FnQPJKQLxH0=
X-Gm-Gg: AZFdTZd8t1OqX8h6jL0wUncjJYEjFy0l1MF56vz1u6c/SBJq5LBqnspLV99HY11tceL
	djdy/9TZmZ0C84WhwycJQ6QT3TjSjeqWgPaWbOJfRKNgB2R1uVd+ilC20CESAZg29qd5cpoUAyJ
	eYIONk5auWbix7jHfl4aH9Rvpg8kd9d2yzoZ172hSDyRXICdqwQ9tlpnMJUKpDceQKL+Qw08eFt
	GZxxxiSTC3kt0g8asntaaNOsaykDnEnVGdHEI/N4Pc/8aCc3GZ9PzO0pMhkqABUY6SNAX/tl1nj
	Wfjc4bOG64uGu6OlbS4yiO/M0lePZvkB+hSEB9aiORZA13TusPn6Kz5coMBoaYhL/udSVXHxQvJ
	PlRPnw5y8YyqGNPBTul2kX06VRW6Bo+nf/yycUVNT6Mq6pSYszr5i5SgEmI3Q3Z74wBlcMV/71K
	OpLWqP1ZEZ+K7BCAHlxb9fTKMMK424x06Pj2j0ZXMF26P0ZLzI4hAH3lQSaimgDS3/2P9v7iKWg
	l1BY4kVDlXnzwu1SAXLLfjgszZ9zOrIjEnXnfczr0sDWjbfdBf362AaEIiNpuDhzyxYYKkt2qY0
	ebdG1G4/8nPqjRgKWy3vyt7iufHHJrOZxp95J7/tIXgckRcGpy5/H7uwAckvM2loGUn1z0fel5c
	ebb6fxsFBi7TuwxGR5A1oV8fRSm8/ivBusW6c85eRpSkTp2xpz/nuxGu+Gw2mTooU2S9nWrKA5u
	pqaeypyllAa7/AJROOeGzxy5QPKQHbW3TrPLX85q+upnvnkRdGRihk21/iJ1Q5CtBwAdxgUUM5t
	RrGcAqGoa5HP/t4h+/QGgC3NjNrqBCjilFTq8EoaHbu
X-Received: by 2002:a05:690e:4882:10b0:67b:fe86:5d5e with SMTP id 956f58d0204a3-67f72441eb1mr3917000d50.89.1796711014509;
        Mon, 07 Dec 2026 22:23:34 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1b54fsm5835604d50.15.2026.12.07.22.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:33 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:29 -0800
Message-ID: <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for foreign ioctls with
 a NULL argument
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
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

Check that another driver's command whose number falls inside the ioctl
table of /dev/liveupdate or of a session fd fails with ENOTTY when its
argument is NULL, and that a known command with a NULL argument still
fails with EFAULT.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 3e5a29b070f5..f3d4589d3915 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -534,12 +534,18 @@ TEST_F(liveupdate_device, preserve_many_files)
 #define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
 #define LUO_NR_MAX			_IOC_NRMASK
 
+/* Hmm, it's another driver's command, but with a familiar number! */
+#define LUO_FOREIGN_CMD(nr)		_IO('T', (nr))
+
 /*
  * Test Case: Unknown IOCTL Numbers
  *
  * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
  * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
- * known command with a bad argument.
+ * known command with a bad argument. Also verifies that a command whose
+ * number is in the table, but whose type is not LUO's, fails with ENOTTY
+ * even when its argument cannot be read, while a known command with the
+ * same argument still fails with EFAULT.
  */
 TEST_F(liveupdate_device, unknown_ioctl_number)
 {
@@ -567,6 +573,15 @@ TEST_F(liveupdate_device, unknown_ioctl_number)
 			buf), 0);
 	EXPECT_EQ(errno, ENOTTY);
 
+	EXPECT_LT(ioctl(self->fd1,
+			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_CREATE_SESSION), NULL), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd,
+			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_SESSION_PRESERVE_FD), NULL), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, LIVEUPDATE_SESSION_GET_NAME, NULL), 0);
+	EXPECT_EQ(errno, EFAULT);
+
 	ASSERT_EQ(close(session_fd), 0);
 }
 
-- 
2.56.1

