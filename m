Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199252;
	b=rdOUFQuZh0tN2hzjKF67NM5f0ZPRpfVW2TcdXabsq4n6NR0LzjLBcaqMkp4R732oFgQ6
	 ZclPwJn3OyV6JJipIXRL74YXfSfEXYSSjXHgniERyvbubDoHB2lGQ/eRwkHtekFx404GY
	 Mq26DQTaK33XHfZWY/S6DFF79Z1utS+FrihlW3TILW4NZaE4sI6zPVF6iRh1k3UCmYSuE
	 Jo7d4pe403ZLwyNKLC/99gFxE7wTgSIhd+OqigMKl+kaZfEH0/vMRz1Ys10zDhNkn7/eC
	 eXaocWKcI5ZJcIz2NMNKkjgGAlbXwOo39OflL2a/9uWU+kD3ncvlwxnlTQy/BGJpmWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vRV7ZG51lA6iA/YBE5uFRZfuZBFJi0NKD1mjlcQaeF8=;
	b=y1WHsWOZ1kC+w6mQuA691JumonxC+U/6Xe2t9+VE7RNVsHunwaVTPxe4Qny7awfpVugJ
	 ee0krhzX7a19C6LECFqpso9DkpMynJ7wXwyqwjRUI3ZCCfX64nA2U6v5ygeV/S1o21nsW
	 YHb7D27HxBeY/+wBRO1TSnrC58O1ULCnzJUGdgqMCYBlKiZueEZzOXWcCzZGf7/T2KUSq
	 J4fPakvOsAPfBgjK9cECZvwqC3DRq3lxfBlv/S3k9PA7C8CC34TK3PEkZqnO81y+yEfwz
	 +0yq4vhXlxkxmSjr2BbuLZQkM0lNIEbezJVY+0Ct9Aw4B5fEnci36/dS5K7GVIZRJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltSmKCgT;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5714C606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5714C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltSmKCgT
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso2049817a91.3
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199251; x=1796804051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vRV7ZG51lA6iA/YBE5uFRZfuZBFJi0NKD1mjlcQaeF8=;
        b=ltSmKCgTq1ua9NmxqycRE9jD7L6RigQ6ZIZRiiREIHDO9OHTzbnD/tUA5hj/1yaPsy
         h0+AMQMenddG0jr6XNXHAQq0De/9KvDFypMYYRH93GkxDGzPdKWQ9iohiCN0s1QdVtwA
         Drn7d3GaGrF3lUJo0szcf8nsHgucK2XrhSvD+NphybOclsC64NNalnm2Taiy5dU62yKU
         RbtyaAYNF/qa1DxO3uRgQ3DK5uU/l0tNlVJ8/fZbDsHn4z/YNAwFz4LiqJQqnLkVmgMW
         1+AroPdBVjfdXstqt3fuzfw/YuNtpTqi5mZGLxrRAy3ovjc6W5xkjfVytqD4oRasbXlT
         /Rrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199251; x=1796804051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vRV7ZG51lA6iA/YBE5uFRZfuZBFJi0NKD1mjlcQaeF8=;
        b=GKjpwYY417Yn0LcmLFeDq8+RrzDQBS2JCGzp7lhCdYTpIeP5woFswlPCYNZqy4ebcI
         ZRaApNzBX7cA4f7+oSg/4l60zvC1I7C3pS6UyTUruj/MD3qFUTjcQDFiRFWQtJSPaKao
         9jXVKsAtLEncyCj0cZlIrACLwCL0NuS3q42HKeVCumbvyglRN5AavoaBgSA/wht0VnEa
         XjrstSRfPbjtI0faHe1ix5ZmIHsYnaXKT3X6ZviUCQVUxCDYkTrKWRtAErp4KVjzrhEG
         wKPPoIg8i3I+DQiiJ8l50bzlDaJTDzGJ49+RyvuFV8snlVPqg9rSfvhn7Q0NannXGscD
         POdA==
X-Forwarded-Encrypted: i=1; AL+hErFrRmzimkatrwBJhyZuaSGX8Dt6BcAsXs7iZFGcn1MQHvm4L/fkl/jSZO8Xz/FCRVyz0zgPcmdU/BKRroC8Hz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hk7sVpias64MX8be//dhmvxf0C2YMOp49+HsTSJrHTjmM/5Al
	+/VzTfDJUel72FKER5wahv4ZaYXKSsptERBQCJ8IHbyRFkfQXRdx83tP
X-Gm-Gg: AZFdTZcePPqTw6FTb60fyMKMOGUhK0RrOp2GdRfSc84q+iKCijl2ksxCb82WHjrPIa1
	erbfpKC3gamgwkGUCtbQkPeNSgq4A7vReYQzpAm8bFor7f4vlCIIEN6aFJ2NQWgcE5KfmEm+8dB
	eaudCA03r1gVaUhiJaq3ZQp6N5upUGE78xUvZRFK5htQW7qNjJxGiFhkv3Q/yequgMHYaWb+LzP
	D8E4rQm6JZ2F8AEXTeSQ9/k5qbIvMDiMyI+NHcIIEiuIIRwYEPEjIiCJ2RjKxBKQXsVw8m2A+mL
	I1l+LVV7VpeOzsOwkohIZTPBRyVBl4ApcrT2Z6Yq6NgWVz2Y8JuK7tZiKZIfxWcymCKTpLlSV+F
	Bgjh7hktdSx+eo3Hs8kG2IXQK4QKRZwwMwvtoodxTh6pPfFzJJREXAIJ7sAsqDP/c5sre0+OqYo
	bMqWvAZzodbS0BDjCe+VSsaeOC/wBC3a6tThMy8pgPTemBRwa+4KvqJCRf63kktrZz/7bhj/5iR
	p6is5QD7JTHGxtxXtWiLUhteykqslOIxMyUZdM3YmYHriaEyK6QAtEZgGlRe0ofNBJ03tN1vox8
	5mb0KMVYddvW37E71cRyjxPPtVbG6DtgEUrh08PDbgvnHznKNIUDfEMvs2EqyzYqr4MV+JDOB56
	ceH5gaS7RJbuJL9VCM+yeFAy1O2hmZM9zEClywaDv+RQdEVMoUMm6muUqShbPx2e58Zkqt5sXku
	KksBrFD/FzZ3nxU97D+82utcgTBQL1Hzn9nbQ=
X-Received: by 2002:a17:90b:3e81:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b41c977019mr35150257a91.56.1796199251259;
        Wed, 02 Dec 2026 00:14:11 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm29956405a91.11.2026.12.02.00.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:14:10 -0800 (PST)
From: Gabriel Changamire <gaberashawn@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Shuah Khan <shuah@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Changamire <gaberashawn@gmail.com>
Subject: [PATCH 1/2] docs: proc: document Seccomp_filters in /proc/PID/status
Date: Wed,  2 Dec 2026 08:13:42 +0000
Message-ID: <20261202081343.9325-2-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202081343.9325-1-gaberashawn@gmail.com>
References: <20261202081343.9325-1-gaberashawn@gmail.com>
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

Commit c818c03b661c ("seccomp: Report number of loaded filters in
/proc/$pid/status") added a Seccomp_filters line to /proc/PID/status
in v5.9, but the field was never added to the documentation.

Add it to the example output and to Table 1-2, next to the existing
Seccomp entry.

Signed-off-by: Gabriel Changamire <gaberashawn@gmail.com>
---
 Documentation/filesystems/proc.rst | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..36a59f38e1c8 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -202,6 +202,7 @@ read the file /proc/PID/status::
   CapAmb: 0000000000000000
   NoNewPrivs:     0
   Seccomp:        0
+  Seccomp_filters:        0
   Speculation_Store_Bypass:       thread vulnerable
   SpeculationIndirectBranch:      conditional enabled
   voluntary_ctxt_switches:        0
@@ -288,6 +289,7 @@ It's slow but very precise.
  CapAmb                      bitmap of ambient capabilities
  NoNewPrivs                  no_new_privs, like prctl(PR_GET_NO_NEW_PRIV, ...)
  Seccomp                     seccomp mode, like prctl(PR_GET_SECCOMP, ...)
+ Seccomp_filters             number of seccomp filters attached to the task
  Speculation_Store_Bypass    speculative store bypass mitigation status
  SpeculationIndirectBranch   indirect branch speculation mode
  Cpus_allowed                mask of CPUs on which this process may run
-- 
2.47.3

