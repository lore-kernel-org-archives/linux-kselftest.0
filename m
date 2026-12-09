Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828002;
	b=2zzpivCuR7pnMCNzlI/NJFovrR1a3l2WX9G37bYt2J4RZe5K738nVlFP96h5PC/XhVZ5
	 DpXIT7BelSro/WpfpeK/Si/wy+AreqGYlFYmgc0kf/aNI4bpw2Rg30GgUqbleKtQuh8sl
	 HGy9+0t1CLz2uqWBiUMf4g2EGck7YYEJs8U5YRsC8b8EMLrH/hX0/hrnejddw+W+sBVEX
	 YQxloIgvQoYluHxW/0lcHoWlox8ycoJE7QsJWqg1TIk4HEt70jir7LrvimzL9axasgDfU
	 xoX9Ha/RQKh1evZAJyK+3RoLS4qWY88TzryEOVMbSNUt9N84I2Ya/8BKVPslr1eWgvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PkykBZSXXKnA9cvCw2WrCpTCRO0HX6rDFuPkc6J9a3c=;
	b=QNsYT37zl6kidPJA5r0zSlrub+hXZMEGzMOcDnE25lAHJ4liU6lgkdbkKStxb6/xyAK6
	 B6BlpOKebZdxDDm76DK2Us0TZNP496sNnowlq3MjftzBF1psuS09nxVunoTdcJVMwsNm9
	 +5psKzJEpu5pqo//KBwTHBCaLFRDRunQjSRw39T4uAQFB/x+sCQf3esuiapT0FwunuWQl
	 oy+/04HEo9JuFNKQEBMhWO1eBM7E1fSBXmP1qASUGy4zuhmWhMKHzhMdmkIhLqFShSA90
	 Bdk26CIDFQmSHTHNpfxB6vMEgirDyyUpGczrhw/+u7p+7DyJYLanXmKRlw+qy6Tj5tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="c/VzUgUj";
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472DE60A261E
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 14:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 472DE60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c/VzUgUj
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso1155973a12.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 06:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796828000; x=1797432800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PkykBZSXXKnA9cvCw2WrCpTCRO0HX6rDFuPkc6J9a3c=;
        b=c/VzUgUjo+N+fzaT34EdnMv9xLj+mAn92Gt7bKNgug8YlawypnnzgdhJfhIAfdY05A
         eDhMYrC6mKXtMUslft8SOp8xNPkRmIFASCYFmPcupPf1Dp3/yD7LEuWJkE00uNblskBI
         9PwM+zB2L5unn0TG8YZG6E9e9pPaGw5MJPj81tdamkmz5QD3Umfrq9XGLBJKjaPaPG/Y
         dgMNeY0hIxDzzKxIs0oF7QwEHbWxaxLzSIKwk2sJF66Rsfp+IMzznLbs/5VDHTp+7o63
         Ihu1Wm5Eznldb/7Sq1bE/fixT+gbtRGSDltVCGONTjO6PdgN1OHTGVTgfm7Pf2eX0C4j
         vaww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828000; x=1797432800;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PkykBZSXXKnA9cvCw2WrCpTCRO0HX6rDFuPkc6J9a3c=;
        b=bKKrgyY+cpk2W+/5wXJxnAne8TkCwTOX2twe9chgXfnFOV3WKWLrXhsIKohPmn4kST
         tqsB6Duj5MkySJeOHXHT2Tsn7JyCOED7dBaQjJ71gzMIHCs0TmFaZRfHs6VoX9/i1W0k
         1vQ7+N0mzHPc84aFown4iWVjOZvvoH9FPbo1kLJq2Jtrt6x0+EZpT1UaOLpyDQyT2Lw/
         4hp/qlFfZVkC1sjOCRDg1mQ/UBun5zMWRRso5QpoIZxlvZUH/Y3BcBG8rj6pWOoOkyUW
         7kggcRyEuJMWouB2oNJCvhFUGkp4iYiwPqMgmXOztLNYCXhAssI6dIFklKDwQNUhFRCk
         /7Jw==
X-Forwarded-Encrypted: i=1; AL+hErHBeazbrPtUdqO+sak7hq95/07ptHxFwH/v4K3gVMOLorEUjbF7x7vzhWwRftt6gb5UUS78A2OQgsJlUw1xoZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0uTk6h2zNRP9edVaW8XSJMYnkuDjQ3tFKJug6fQkRU1N3TJUX
	y5Gsedc6vPt7A0guzvjZlSjHxLFLOMqXHDaVQmVFHbrIrriBoi/GAXELWE3xQEMLZR2F
X-Gm-Gg: AZFdTZdZea4wNGJURbnS7ZO2E9QbNy0zbksE6CRqhCj/1gRzh4GFeMzUajRma0kmg8O
	7O3NIFMCjb8ooFcOv+x+0BdYDf9385CTJplTziO/aCK+h/6vv8dhx2b//GyOwJrJOWmYW6+0qa/
	373PKuGrG4lsWD3ZGxir0FpN/uP+r6c2ac3RrKAM0PNEh5uHvML5Zx/hDgYkNAPDEtvSRwNvX/k
	BEYYyPI4bNvDR9nquTDQQS3/pYqz6W1EVlddAW3e2txzTeM40BPJBI8YoL9eIVkWO78UZ5N+uvn
	xpiW9RdYElx5tUplMwKpRiDPUXAMcumIv9xgxHHIY91wufCa2mxwTN2Eju8d2pi81NejttTkNW8
	zkqnfxnP0MdjFLrLicA8IGVuIkln05L9+u3TNbZykrTNbOtBDc8yfE6Im41c5MeZbOtnW+oPANS
	T1iBQThdjqqxhFPt7ib3Cx7s0mU2kPMzSnIGAc7KxRqtsezMK1h6K6iBAmNFnV3Xq1qtltYGHi6
	IX1LX270q+nrwZeht3h+MB7Cg4/qxkUcCjawQRCfRwV5CdAhHNZwYVIfMwOl8zbf/+4kmmsd7Yl
	CPQjTZuE1CxE9qeMCXBv3cS9psZw6CX8jllxuy9lPcPI1y6sLOyb86COKXwca9nWOL2uSNWKd/E
	WWdM=
X-Received: by 2002:a05:6402:234c:b0:6b7:182c:5d4e with SMTP id 4fb4d7f45d1cf-6be5d678f62mr1841086a12.5.1796827999622;
        Wed, 09 Dec 2026 06:53:19 -0800 (PST)
Received: from alex-t14g7.localdomain (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm780299a12.1.2026.12.09.06.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:18 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: brauner@kernel.org
Cc: josef@toxicpanda.com,
	stgraber@stgraber.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Seth Forshee <sforshee@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Shuah Khan <shuah@kernel.org>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Serge Hallyn <serge@hallyn.com>,
	Natasha Klaus <natalie.klaus@runtimeverification.com>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/3] A few user namespace/idmapping fixes
Date: Wed,  9 Dec 2026 15:52:00 +0100
Message-ID: <20261209145227.114323-1-alex@amutable.com>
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

Dear friends,

In this small patchset I suggest 2 sanity fixes to make sure that we
prevent objects belonging to the user namespace from being owned by
foreign IDs (i.e UID/GID which are not mapped to the user namespace).

Examples of this principle include:
- user namespaces themselves (when user namespace is created we do
                              k{u,g}id_has_mapping() against ns->parent),
- all filesystems (in generic VFS code we have sanity checks failing
		   with EOVERFLOW if uid/gid is not representable in
		   sb->s_user_ns).

Kind regards,
Alex

Alexander Mikhalitsyn (3):
  ipc: refuse ids unmapped in the IPC namespace's user namespace
  fs: refuse IDs unmapped in the filesystem's user namespace on setattr
  selftests/namespaces: add tests for IDs unmapped in the owning user
    namespace

 include/linux/mnt_idmapping.h                 |  16 +-
 ipc/msg.c                                     |   2 +-
 ipc/sem.c                                     |   2 +-
 ipc/shm.c                                     |   2 +-
 ipc/util.c                                    |  35 +-
 ipc/util.h                                    |   3 +-
 tools/testing/selftests/namespaces/.gitignore |   1 +
 tools/testing/selftests/namespaces/Makefile   |   3 +-
 .../selftests/namespaces/unmapped_ids_test.c  | 332 ++++++++++++++++++
 9 files changed, 382 insertions(+), 14 deletions(-)
 create mode 100644 tools/testing/selftests/namespaces/unmapped_ids_test.c

-- 
2.47.3

