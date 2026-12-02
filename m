Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251487;
	b=p1nHE6dqYqL2v2qDoKTAvY1VnDcLNhF8S9VpXYi25QvKHFNFCm0hx24MGYJ28Beq/W4e
	 XkCMPHRKeLx4uHh3Yvc2o4Lb1ZN81+6dW1wqLkfMcf+hgtUqgtLVDjl8s2xQHQ8utnqEV
	 PATtoEQVwzo2u6AZ9EPFf1tu5GSi2JXVt+K++G7E9pWUwvmv0CfAfLGJ9N3y7BiNBTXvv
	 8EL2tjlrxbiHZQK7wOkwy3N+3OK4DH7/hyeyBaAVeM3h1MDzovR1h3wQ/AzXpBIOuNrdO
	 uq34c8sovhtlav/Y4LakX+TI9ND/8O/PO8O68dmEJbiDI3QfNkiI1kHzAxYHjCydWEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
	b=DPSR0cdJhzVh75dMFbN0dQU4+f6B7Hvrnqk952PYHchH4patpuSXtGQotoIyqNsVIpQS
	 nX695bcJxC2NS9jY4cxdM/rq87kSOuW02guxGfX1WdhHPwkhSa8rZfnuPjwAp5UDLZiHW
	 N9GR3xktHhCqr9iRttGDgpCq8D0Wmh299pJuRwcCd1UGTM6DIFdfoqjC5UOhCU+Afo8OW
	 dMDz78Do/rujzII2ktxXF20tfUI3prdyyGJP4P+6l9AgU+AaeFk4o5FYeOTIP0OrpjB9/
	 6QAPhj9Es0oO7OGx7+RWfm9u7zacp9dWZ1LZP+JQxqCTEJ9nzsBPTDiTgmTzAe3S1dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j5aA1nHn;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7ED606A680
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 22:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7ED606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j5aA1nHn
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db8985419so4032668d50.1
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 14:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251485; x=1796856285; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
        b=j5aA1nHnhpzF9ka/ls8mKngoGkstVIL4YJqbVBF5y4zlshqHwN1Y/NEvyvM460fNNm
         Ql8XMJy+7NyNNHMbgCgyiky+j7VmJuc240MV2ObNhy0X7ufPs5coWZuTeiiOnBrYzor2
         M85bFOrirmI9++ps47eui8cCzNDRbHEQEl9Ns=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251485; x=1796856285;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
        b=2ElamM2F4upDFjdS6qT8D66ywj5pqGk1znEBYfo3PiQL4tdmFM554s6uiWUhSB++ee
         rFJL3AgYZj9byQsy8hKPI8JZK1qEa2lrP4aniH+mos530foeH9IbrB6JAMxyG0BU4NL9
         1sUAVjtr3IFzQYBJiNd/w7JA9+O9NJznXUe7wYWDsfZ9R6Czxf0VBphAP7k05T1Fecgi
         v4zJFYGZypkYxYaTi9INdPyMapd2xT5qTNUdUt8uKCD1Ouun/41UzXMyBKQ00YagTQTB
         FT9a82jM+HMreF/08bnqdcQGYjmFITedWhQ0aCRCJ62OlGwmZvS/CWoWY3FKcp9MS3Vp
         DVUw==
X-Forwarded-Encrypted: i=1; AL+hErEwN7DaRlp0p4nAxEPJv74zqyZeqJTb6ZJ98l0Ma0TuR8fS6ncdQH3/pkLh/ZR/EjO89cErKpzUaIvbSgOOyc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KJbAtUEFYCG00E8MySEMW7ah1HzEo7hmCDiby1r3K5utAMF2Y
	nTG8lSOCMLZ3yIDVyEXUrQ7tYFtmHB9xfS7JBKhwIgWIdTHi4ZrZpYaHoPYQ2YoaT4s=
X-Gm-Gg: AZFdTZfJLo4B/W5Tr1MqfmUCI5meKpxIuFti4mHkm+TaKS4bmxu1ie2ihPsVWwnLPS3
	IewAeRVMAL+vhzGVVg2Exd9X6bYU+CsucTtRtqJnubAWMIHcK0+Rfi9UyWTWXzyIATUAEpPYqCY
	S3djH0G26jfYMz3MN9rNUZ6ndHsWw1NIgYMvo7q1YTkiJzu652TSwDeAM2GrRlbmC3euxUPqmtH
	7ejEP+K0x8PmLTOUKofidJ+mn7/YIKWIs2zP1KsD2iDLjDur5G94NBcRR2sJUaIz5N7e/uAOljP
	Z5nvWGhnPlf/ALGHdSBazXJ1BWHcdMxCh4oi++Ev9v8NRawv54kT+6Qag+QUiCKNZZzdDmszq63
	F7WFrfY10H7Iljp5BkDbrbvv179l6/ONyhdxwVk2ol4XtraBO/93v7bB85Qo70c1JXeBuCKIbnW
	Q5WinwgEi6GaRRcnnWEM1crK08JE5pAL3pNKfYbqcRIYK95+JuHSu/XbNsyYi6eaiA2ibWLug+R
	p5Po0Rr0+TZM6TiLor3QNWxkQU2ziXf5U0KR9rvOeQlJ2SFVB/hJ9Uo0seAf6OMKZgaACrtbqg5
	pdVFL+omcqFEFK+AHT7MBMzczAEDvxvWjqVVzN7/LLfIwR8MRo0Js4KoX7jgS+lke9394ofp+dD
	Tfy+f1jKxiuxV5mYRfiRfu06Kl05XpSpk9+AVhW1yJMJk67yGztLursgJP/HeFcVpXI9AZ69PWT
	G7at3hGl5lzULAW3ira/9mWaxOmdgdpqsCGwRGPxOW+2Yk0pqIaKjjOvhRINeJ+ggIdDlwBYOAH
	sCIQkpVVn9PSsWATWa+YETDOPuxCHRpA8SInBcxak+w
X-Received: by 2002:a05:690e:4881:20b0:67d:c1e5:90a0 with SMTP id 956f58d0204a3-67df42c30cdmr13540399d50.11.1796251485458;
        Wed, 02 Dec 2026 14:44:45 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm18678643d50.5.2026.12.02.14.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:44 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:42 -0800
Message-ID: <af0418a555337f9f016f8bf5d4853ad2e132396e.1796251200.git.chris@chrisdown.name>
In-Reply-To: <cover.1796251200.git.chris@chrisdown.name>
References: <cover.1796251200.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
 numbers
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

Check that command numbers outside the ioctl tables of /dev/liveupdate
and of a session fd fail with ENOTTY, not EINVAL.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../testing/selftests/liveupdate/liveupdate.c | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..e6ed7a4142ff 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -530,4 +530,43 @@ TEST_F(liveupdate_device, preserve_many_files)
 	ASSERT_EQ(close(session_fd), 0);
 }
 
+#define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
+#define LUO_NR_MAX			_IOC_NRMASK
+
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
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, LUO_NR_MAX),
+			buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE,
+					LUO_NR_BELOW_SESSION_BASE), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, LUO_NR_MAX),
+			buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	ASSERT_EQ(close(session_fd), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

