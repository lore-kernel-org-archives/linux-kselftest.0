Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194430;
	b=OgcVW5tAOivBGFK7giNIPTMJf04RjD6hDPgRd1o8wceGb16G2mxOZ4xS1Dn4CJrcESVV
	 TKTlim10TRE0S3IfDna8N9lAEcN6LUEYUP7INpGUteeTzIKOnScAKWED/rR8UvcvTZPDs
	 2bqk5evrOM6cJEqSjkFw4+STzy2hMvLujLA5/Xxju0ywsyyERaH0KiADv/+UykUQs0C/A
	 AXwzqGDtU/F0qYrl9cn0VtqPIPNNAslSS1gN/IE+L7HrWFWXpEcfiJbLOb3hkjt+pJ0lB
	 a7WMAoyqbrq97EqrHSQpf2NouJRc0iKcpv6Lvb/Uy3nz7cbxEs2EBo0984LxvNUZF6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
	b=CIGCpDLSn1SAypgjCwvlu8atVoXQ2nWK29QbMafIzuAAluKloVNCBUR5VqcTt7Fq/AeC
	 +7PRsPmLr235Vq8uIUJ+g+NiWgVgQiKl8uihIWz1kI6jMjUyOOPG0il48XRx4g3wNORjz
	 siJVHLKaWX7X2kkLnA/yuJwOxC9jUDNYDjA2ctoqSPQmV3qDMyxV/VpWD3ylvGedhlXMh
	 drqyl+ijy++Zwrykr0kNdgEpoJ0oqGBytlru4snrHh5h/k2lgEnL8ZUER7kzEBLXJuJWM
	 urV55xm9MVKilRdJsoNYmJ+3Y7FIrfG5muIZWbSAelYokIue9JvGn/PJZUe9/xdj6eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qbokJr+w;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8A3606A691
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 06:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8A3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qbokJr+w
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4cc793704so103666967b3.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 22:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796194429; x=1796799229; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
        b=qbokJr+w2Rs5CxcJbWuSLlpMDi/dt68fdjL/3qKYWq+MAdOGsJvJg/cvrbQxy40AJy
         ijT5+Cz+XijgPXB9/ZjViS+ZuR11H082DmnM28KSuM95cVlkv/sDCdic+xu8qTJU+kUO
         mZllIcsOm1SfNwdcpcJ6cNu6/M5bq+zqCiv1M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194429; x=1796799229;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
        b=v3HbTqIxavoE9Z1sxcdKUKWt3Ownyjlze+c9YAPENKD+gbLpZNwBa6JXj2X+Dkqxds
         d+g4Jt0yjvlPJKlT0TxbzkYlaHAau/IvM+jFozZmN5Mz2+GMcWP+v2o8aiKlT1iT9DbA
         DPTgttFrbBd6kuX/z2EfjdRBpGpI0mugjKjreAHq3PuW/8xnr6/DaGNOr10GHS7CALVU
         MU5Ka+/nIRWOusyL6UgKX8DGvQVmHkxegXdP+vlZUHO3fk5r0MbYGc+zxYMuMjWyxwIm
         wxNAJw3SoV1zFg8pYwedN6pA+3TLgLo4qnXGVQTwZwyTtY1oVY6neSQ6DTqYK1oddMUM
         N3IQ==
X-Forwarded-Encrypted: i=1; AL+hErGEt2EA5jlo0Fjb6Gqk1f8a+0MZJTr0aWo2riDOF1BVuhWWnlJj98kSQceWUr1S3bzQA/1UVrp/ek0m1MwYNA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2mgpP3/SHA7I837uZLQxmoZCUuURJkAF9C4EgmcD6nAI/ViWB
	BdWOXsn6h7vqCQq7B8tRa3a/5hwIEdrpvcswgEQTCx8zcPPXFgZ+wWbNSNmGMUuAzYY6YD8Ndhw
	28L7PRiEtgzHSAd8=
X-Gm-Gg: AZFdTZe+BmukyEkowOTLPh354hC2o0kqbrzgv4rONJmImRrY+gALmIWk0Ra1IwmUorp
	cQ0v2dsm88OJW2JCHhviTZ3CGlPsJKh+R7YFMztAixzaqUy7ksHsdKc0KAKJ+PCnDuwkIlhpJ4J
	D5lpxPQrvXI+wMJAy4+0K1XqXejM9V4Ra4txxlKfHCQlzCKRfU3XXM35qSTIkG2yS/UbtlAHNiG
	HqEVAv+GJPU+8XqbybiG4Omkb8Bt8NjQQ0GJpjR+Pk9CZVGRZM1LSIyDUVqxTqhv1iZiS+ZXyow
	t/Cqf6n6jS3g9SZQu4yki6zfAqoLkoi5uJ7nL00MADhHSkL1nt6HcQYLd0sWHu0t6gmS+jwpp3K
	IQKubLW5/ZnuczI4Uc2z7KC0H8U5D3nLfT5cfB1PEGHkAGnp++D3pjX9Zl1vGyZ8wDZlwoP1D1P
	qjbz5n+x9lCfby0cKFChsZBnh/Z8r2cBu9GDyDPdTweOgLyiiSf7t9eChgwV6dHjgUszDIn+2kc
	Mg2C++dUG1FJv7rxAxwqDIjB6vfqRl2njnWeBNNbp7LO/CvcBjacskoGZMgKGvHPYPqtbEUgBLu
	3irTE6YHDT+tSlkDyOBTVrouWOTvvnYnAEDpryo7jsdvMs4bxK+TcLQIUdHSW9jAlcc3d1yrzFP
	H4u+TBjJXddiH+F5VNmDENR9rPm7JOWVUpkQCfXVKypigr7Qn5xgWTw1EzBBn0nbOBmwQyV2teH
	zkj05ek4TpuozY4Tu7+PvKVIQKeJRfX9vciYuYJeR5Fbpa9Qbl98/yO1BXmIy4I2Ujrm8z2Yxmk
	FfYMp5gGjvERWBs36Vb2dI=
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr17396897d50.125.1796194429497;
        Tue, 01 Dec 2026 22:53:49 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm17683780d50.10.2026.12.01.22.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:48 -0800 (PST)
Date: Tue, 01 Dec 2026 22:53:46 -0800
Message-ID: <77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
In-Reply-To: <cover.1796194107.git.chris@chrisdown.name>
References: <cover.1796194107.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
 numbers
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

Check that command numbers outside the ioctl tables of /dev/liveupdate
and of a session fd fail with ENOTTY, not EINVAL.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../testing/selftests/liveupdate/liveupdate.c | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..8df62fda4710 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -530,4 +530,39 @@ TEST_F(liveupdate_device, preserve_many_files)
 	ASSERT_EQ(close(session_fd), 0);
 }
 
+/*
+ * Test Case: Unknown IOCTL Numbers
+ *
+ * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
+ * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
+ * known command with a bad argument.
+ */
+TEST_F(liveupdate_device, unknown_ioctl_number)
+{
+	char buf[64] = {};
+	int session_fd;
+
+	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
+	if (self->fd1 < 0 && errno == ENOENT)
+		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
+	ASSERT_GE(self->fd1, 0);
+
+	session_fd = luo_create_session(self->fd1, "unknown-ioctl-test");
+	ASSERT_GE(session_fd, 0);
+
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	ASSERT_EQ(close(session_fd), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

