Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730354;
	b=s8EUL7D76dzYZ/hYNJ6K+kM8egLIgOF9qMBH33lJOyHVe8+nlypATnYcTiWUtzAWSDvT
	 FzovUsU0MXmEo5BzvU8DRXofFBuwODGPLsrUJi9H0uezqizLUpJFYNXEj3sShkuSVaKao
	 wV4boAzgGkhJjgwFduG9pyeYVtqeWFFXrrSqly8VXaL5JxknTBCMhHvoAjoFfOrbWfudy
	 QHuVXseX/KUS843ybDv1iKoFyFmCgLF0ipaKXdfoIMds66EzZMaab1k2HEzubs4LyWhAb
	 /PdkwIPgQJS0onXFGjl5kKBoXqsF4CeWuxwaqVkRJOhq1RndjfHGdpOddSSFOicPZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
	b=FWFWeRJDzddjSff8Py9bJPOkQTcxZcwpn1WH6d5EtKg9kAFVAxS8KMyXqaLjaHYTLBoh
	 Qe1goH3iY63R95mqCecpVJfAW2EnLvYynGpkv4rYLn8+VFcOaTyAxc/GO3D8UME8+7YXt
	 V6G4wmiNxJeAqLELhD+D9kHEAU05OCtJLWGVevN+wOkQweWZhXnjLR/tBggH4R61AL6+h
	 mrPur0JlK8cOdhNnF+7dvBHRuUR7oTz8W8fbn+a5HTsvHIM3wV2sTF1eA3ZUzZGD/sqVB
	 dxCco3KJ6QZ7nMB284Hc9Byv4n4bkMGH7x2t8YAvqO7+6bf6gaJxN0f8w+tCOVE6Riw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o31c1DzS;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C800606A6AD
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 11:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C800606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o31c1DzS
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f1d18fbb98so28713985ad.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 03:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730353; x=1797335153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
        b=o31c1DzSmH3Y/F/hV3Yl2umpZnA8S37Q+jra0B264MQbxzGbBHtYyn938ejzYox7aU
         fMijixm+U9aaqqDLhss89hg6HQK9Tumm+cYToBxKqQboI9ouB1fMj9mHgXyVeYMaBuqa
         W9/QSlIbwPh7+KRXiKNOdw3bvdU66TZpcIQzVf/DHvzPykL1e5fWnYSIIcMsEIo0J4qj
         fhojhoirYMznfocaJQXGVNr6twCIZ8s9G2T+0rhsP+Mcu/jlPhbuTxqNFtpGxu2WTSZ+
         SvxrsbO75Itq9oaWfnZDLhesniskZERQVj30v/wRv35DB+6P37aWXHoF+Oi5vLe4pN6R
         nC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730353; x=1797335153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
        b=GiRfsUlfnd4EKa/0faAqOu9T8DVzfISVGoa1/ReFjzPj4CQ728KqyPOgcNV1zXozsh
         e8sQ5W/JBnW/l+bYBaxE2OB+WQ7CMiwzbnUeEDEQ7rUj1TJLoUF+hA2O8UtxD/Ug9b1U
         YtEO9MdASskN3uAOEo82j2J91PC6+Qo5URR/4VPA9cGi5NyZ2BTw/H0k1+DozcipL42I
         M5N0RQrHFrH0qse8ovb99LI/rG/zm7KGncpnFUXJhiE1zpVLK0n1E68BgJzpyIAxpVOD
         +vSiNbtZhfinX3C6dLQua3qioiX1VzwZ6eGLLAuYPxaY7aUyRg2ZjVdx+C4Hwbvzy0Rh
         oggQ==
X-Forwarded-Encrypted: i=1; AL+hErGO+TjyliPEwJAGpynjzFv+ReHqnx7PwY6lQ19QZn6x+jCnOO+1VIiQvbG7QXNY8/H7piV6ac2wfk6d0TCNjo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtjg8DbqTBqC1meCxzhaP4Ktb+bjzeXDv3FMKYRStGXFqzJ7zk
	xRO3zRsEf56RV2akHv0YfBgLMCqq+s7koQgcFSceSPQ8CBxqp7RVrA/G
X-Gm-Gg: AZFdTZf66bL2/Dr/MXzTNxcWw81QegS2c+LQWAOFQLemyedEjOvmKjJIGz8jo/46GIZ
	H9jhQxKNKqyMSNBJ92IaovKaTQLFGXxAQgHNJ5MHp5a3tMlTId4Tg44UyGXh99ywy4u3tnsAZB2
	eQ+rrttXmUCRqv96MfgitTn8TQBxEItu0SVftVOt3w/TKfruhTWsjR3FgqDHIZHx/JUceKTa+ws
	in5bHl7naMHrWqQAq0y9N3Dw6+RpMRIqpowd+gz+itXGckgwz6t49Nmy+Sf0mGVDY06PjLDjjFk
	tboeHgLETK9Td7omO7/Fb07pjj4UfctCGN2H6LACB9nOFXPd7vrAZnEknVnqZrb5it+FDpX2Nag
	g45AF8v3khmrZ6I1vEX3z/54Sa1GnrYnhOvrRSpNjCSLCn0pw4w2t1MzqOSklF340r4R9MJhigx
	GXNkEY4iTjbdxwoFXv4/ZIW3o5yklXYSvWbwho1d3+FEGoQZZ1uRyq2NAgY++869fpsP94KHt/3
	Xix+daKE7gVXleWDwhPwNDfRxNAUCsi0qojFDiC7tF9W0It+JU7CLtnoW7Y+5Ki4h9SWPiKouhA
	/dlGlPzsz30bz6U0Oc/MswKpZhYhB/MxPFzSjOaCWMIfYQmCc2PexC+La+GiTd8P5ZC+tPw=
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e593:a19c with SMTP id 98e67ed59e1d1-3b7e593a1f8mr7203312a91.37.1796730353339;
        Tue, 08 Dec 2026 03:45:53 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:45:52 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: sashiko-bot@kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: Re: [PATCH v9 1/5] tracing: Add lock-free stackmap for stack trace deduplication
Date: Tue,  8 Dec 2026 19:45:19 +0800
Message-Id: <20261208114521.1085474-1-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255723@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-2-lipengfei28@xiaomi.com> <sashiko-outbox-255723@kernel.org>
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

From: Pengfei Li <lipengfei28@xiaomi.com>

On Tue, 08 Dec 2026 04:21:24 +0000, sashiko-bot@kernel.org wrote:
> Can updating val->ref_count on every lookup hit cause cacheline bouncing
> and atomic contention on hot stacks?

Yes, a hit on a stack shared by several CPUs writes the same cacheline.
The cost is only there with options/stackmap set, and ref is the exact
count shown in stack_map.

-- Pengfei
