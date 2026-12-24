Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107116;
	b=mTc199Qh/HazvSkpilen2vfLLxgQgX7jpNxgFo3dqVzzHHkiewLTAo9nCP8/czHdK6pT
	 xeCsgPmxgA8WlCTUTaqEgBGlmzdcu7su34w8+0emivpUVRZrEonLQxygJ3chNIoy4dBTK
	 dHYmKDVcQVsZAmTeQMPE+j2yoW02oDoWojyaeexJ/GpOOEXzQ5uSwYzFt/LyKniWezDNo
	 ZkyeCwR34w0IXD9My8DWP6i/9hTJGZLn+17P2SW13xrjkdNttpN03K3Qq9Dqpeg1pLW0f
	 QXwww6SN+dkPs4/jguquV3US5XNTNRwnBoInhHuzKlbG+qstr4bZIGFl77hrp1K8SUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XWXWPhaFQxRP6oyaVgBA+BOpE67+hXVzIZVEEPLm5+o=;
	b=0BSHGC/8xmEx+Yg1YLUpvcpY/IrVOOoHhCekzFBJonNidTAcOLP0zBhwoVGwJ0frGOOf
	 d4HDjfbVXmKp2Qz5uCSfeJQcJ1WPBCmaRO2+lIMjuFSjGQVAwL/VhrkrXdwqXfILxDusz
	 czm9Q5W8nOBdzbeyO1Uo9FKUcpaArY/DdgcTEXM3KS1o/JoZUZXdI031hpjITp6mXLeXE
	 YPvoEG5YhKkCWt8+zxK0DhyIrm7zgWE9eArql++4h3XzwvCoxrKwIb9qxVfCErTDriJ0c
	 u81n0a0I9riWo8p0d8R8BRDqc4opIMQuG4Rtko9n3bP1AWzbO6NHYjxAzCGm4TI2Leg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2zVTKOi;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B452606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 10:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B452606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2zVTKOi
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b7839816d1so1690197c88.1
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 02:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107115; x=1798711915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWXWPhaFQxRP6oyaVgBA+BOpE67+hXVzIZVEEPLm5+o=;
        b=A2zVTKOiazaTp4CIDT4oHYQqrR/9uFZexcEwiRGSRBQw50P0qb6jFNwwQQ+Y2anbPW
         Xn4HPwP0i6eE/5rEWHDRgKCCx7XuYI1AGfTue44XunxSNtObT0mxkNqmLHl79vfV64H6
         X4Q8HfSUXRtXT03BZ4mMhSQdhTW67jHq0HytNuJejpbAL3qtSqdPrxXxXfeRe3YCNTTX
         +6Pdhg3TCMeZdWx9EywjzQ6Is4InV3O7VMkb1eELLWnOTAgVOA/4Vjy5R9Qw5hP1+oAz
         +JYZ04PmqRBFi6x7bCKGPQ0661GrXMkfl2czOeyFIbKxTxi2Ox/cFtdadt+6Zawt07E0
         2fkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107115; x=1798711915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWXWPhaFQxRP6oyaVgBA+BOpE67+hXVzIZVEEPLm5+o=;
        b=ZWXVVPZPNo9RwIKbLptAb1h+QIbQ1UMIFX3kVW1dmgQX5OQ3N8iRJh9egqNRVA0GpF
         mbOkw+QLD8Ejd/1SbV41pxwbgvkjy21odFTWau4CflGihKox8zwSN6jwWeNadMmBNLoX
         ixIPvlZUl/AtpSiibR95MmXmA2Y2uhUIgJXp61iiPUzQo/yFRV5QumL0uAHdOJg3r80C
         O2VkQ3Cph/pplaWVFSiRRjLykqn+NF9ZLIAoJed/yo4tuMHx7jnrbN8XskTrkDKgQisj
         q5/tpb0TpSVIZJ+hjLO95BFwXsKm7trYPVgYFMi2C82G/CN8FThmdEUzHHI+Cdmhah33
         R6sg==
X-Gm-Message-State: AB4q+uFZAP4DoKJI/SbZHUxnakUN5MmJaYgHU2fihgW2TC9g8j/l9JJk
	xPYDyZ12xyr/OHaHvQaWr8TMkEUqw5Oxb2IhJvqhKZXwUeBGiLY8Z9vN
X-Gm-Gg: AZFdTZelbuVdkdilqR+1fyta6npM1arqFF/mSh0Zet/z5D4W3Hjmi1vsSrldlXxfeYA
	FjFXKqgpQ40pGvjx2R1c0NgK2Fcl/R7RcZT6vnkG59ScXOidvhjB75pGD+AjbzdRr9lehAlKRfQ
	4fNpeDVf6ujGZIhKv+C5nbHK6bmBaM0a5jp5kJ4o9FfD8pQk/hXD7Gprkykm/xMfeXa2f9wo/vu
	fTpNwNwtMs2QhHFC3rIQhu8Jtt6kq7am9gQtobp9DLBIQH9dGAJw+jW8xqdLQnH81mQLGMdL4Np
	qCUh9ttSJZvjSXZJo/1FlxYlYG1wMTtzaqOlxQhKrsthWb84g2hjcXX1L5luIwG58ASMQ84XXsB
	IraPmH1v2HlqIClprls1DLwOfMX02PfQ4QF7xXwPbK7ZUejCFzMhmdqLh5Y7Jb58LmHi6621nDS
	OR7nffOLj77JqvyUSPUyNRbcj1Sy+rnbb1/FMW3Wt0ayJNhV30KnUZmrBlCp+Oq4Jwe6i4ShTX1
	td2g2XpcJg3TisWfkU+dhOyj0G00K10q8g/BMJ9KgI6GLZQeUbnuxg+3F9Q5eBb8HqQNdRbTWc1
	pe4VjQrK14rUG3aI6y3455lWFHYPoYsZ+bh8ZnYOBXghqjw1MWeZYymdyB+sqp5+DgDPhpWXzBd
	I4jUyAEkgZIk=
X-Received: by 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1c9b8187e34mr7875816c88.12.1798107115165;
        Thu, 24 Dec 2026 02:11:55 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm38260543c88.4.2026.12.24.02.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:11:54 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: shuah@kernel.org
Cc: linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] selftests/epoll: Check nested wakeups on EPOLLONESHOT rearm
Date: Thu, 24 Dec 2026 10:11:51 +0000
Message-ID: <20261224101151.744981-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

When EPOLL_CTL_MOD rearms a one-shot watch on a readable file,
ep_modify() has to notify any epoll instance watching the inner
epoll as well as make the file available to the inner waiter.

Watch a pipe with EPOLLONESHOT and monitor the inner epoll with
EPOLLET so the outer watch is not continually requeued. Consume the
first notification at both levels but leave the byte in the pipe.
Check that both levels become idle and rearming the inner watch
produces a new notification at both levels without another write.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
 .../filesystems/epoll/epoll_wakeup_test.c     | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/tools/testing/selftests/filesystems/epoll/epoll_wakeup_test.c b/tools/testing/selftests/filesystems/epoll/epoll_wakeup_test.c
index b4dcbcd79..d453fd4b6 100644
--- a/tools/testing/selftests/filesystems/epoll/epoll_wakeup_test.c
+++ b/tools/testing/selftests/filesystems/epoll/epoll_wakeup_test.c
@@ -3573,4 +3573,37 @@ TEST(epoll66)
 	close(efd);
 }
 
+/* Rearming a still-readable one-shot watch must notify the outer epoll. */
+TEST(epoll67)
+{
+	struct epoll_event watch = { .events = EPOLLIN | EPOLLONESHOT };
+	struct epoll_event event = { .events = EPOLLIN | EPOLLET };
+	int inner, outer, pfd[2];
+
+	ASSERT_EQ(pipe(pfd), 0);
+	inner = epoll_create1(0);
+	ASSERT_GE(inner, 0);
+	outer = epoll_create1(0);
+	ASSERT_GE(outer, 0);
+	ASSERT_EQ(epoll_ctl(inner, EPOLL_CTL_ADD, pfd[0], &watch), 0);
+	ASSERT_EQ(epoll_ctl(outer, EPOLL_CTL_ADD, inner, &event), 0);
+
+	ASSERT_EQ(write(pfd[1], "x", 1), 1);
+	ASSERT_EQ(epoll_wait(outer, &event, 1, 0), 1);
+	ASSERT_EQ(epoll_wait(inner, &event, 1, 0), 1);
+	ASSERT_EQ(epoll_wait(inner, &event, 1, 0), 0);
+	ASSERT_EQ(epoll_wait(outer, &event, 1, 0), 0);
+
+	/* Leave the byte in the pipe: only EPOLL_CTL_MOD can wake outer. */
+	ASSERT_EQ(epoll_ctl(inner, EPOLL_CTL_MOD, pfd[0], &watch), 0);
+	EXPECT_EQ(epoll_wait(outer, &event, 1, 0), 1);
+	EXPECT_EQ(epoll_wait(inner, &event, 1, 0), 1);
+	EXPECT_EQ(epoll_wait(inner, &event, 1, 0), 0);
+
+	close(outer);
+	close(inner);
+	close(pfd[0]);
+	close(pfd[1]);
+}
+
 TEST_HARNESS_MAIN
-- 
2.47.3

