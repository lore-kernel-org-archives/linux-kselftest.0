Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006389;
	b=vFl5r/qZuFictRb5gNnGa109P7WVHfoRABX+22lkXPokTOaJcg5FZNYqCySKU4RFmeAm
	 hNBO5wzIjsBxA3BO275ydez/1qsqAxDUS4kJfPn6RIksf4a2MwbeMNgtyGBkkk2oTadBe
	 oaEbb3IuEZLhtsE5PTyEHTc3bHAx6ks0ELl7EITlE7CuMN0TgAwCdeCr16muU5VXzH5iD
	 FhEOfTWQHGn0L2+OAmCNrjFgui2w6Kpwd2jVZengQVLUnHnJWtWeo+GbuLkTjUmR9P78r
	 lGk6dgr5gud8MPjm/gZ0P3Wq2udoq/DN1WbjpFxAJkZNCaQYKr8cTSJSdXHuADxEJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X/CU4MVu4r9WRkZuvbO+1YCCz+jKMqJ/Zrz355EdN3M=;
	b=zTDU+dcxT3LNbViTOXa8WmQzWmZnnJFFFhGD0lYiLAVcaiCbT274lELnAgsegeEryPC/
	 B5Y8OgKf3om1kp3GbTsCzQVyGgvQzbWoQmdECzUjZWVb2RQw6XR1gSejAHrfPxuBhaGE8
	 tKZSZYpY7W66LtCGgrLE5mZGn7qyjjX1kedfYkFWBukc5E5hb3FeyDMj+mYyFWJEWdMcO
	 HHzsZwf9jwbKBHQk4t65C6JqMpHXrEZ7fsUEB1zU1zqhsZoic0DXeR4E3WMkb1VhNwBSB
	 yguxuah0MEQb0++Af3wWAQihVIw7M7RENOVole5vXD3zzt9C4QqplxN6BCUcR8Rk3yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQTgTDwx;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA351606A31C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA351606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQTgTDwx
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8629c7cc36eso5626541a34.3
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796006388; x=1796611188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/CU4MVu4r9WRkZuvbO+1YCCz+jKMqJ/Zrz355EdN3M=;
        b=vQTgTDwxAy0m7x/KdAAxgDryY4eoytMXas4ps+V9/U8aQRO4+V1wo/d3/45V8C7NE5
         UE/0Y/aPLjHJ8ExWqSk6RdJmTWlnaawjXEbL4F6TZHRfbcGj5wEyGwpmi92t7KpKAvl+
         rX/eLW5Io7KqIV069qEzWPApZ7UdUCs72g+rWTyHHcIwOR5tCYAXgJfKW7p9PQu8w9Js
         yYNPLdcFC+P4Q7rBBrVwKEe712fcxC6fiDCGDoBf187bHcwhEhLpudxXVZcmjGlX1TD9
         N2esof0y8poJvRYHqIT6UYMm7DHlcHLuhkELUSFCjq5Kr90gAAs0SMVQgHSj8uzAUkNM
         jDhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006388; x=1796611188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/CU4MVu4r9WRkZuvbO+1YCCz+jKMqJ/Zrz355EdN3M=;
        b=F0jR/kEoj4BZ1KZ9RBvc0tvhokfRH+az+fHJO/x8XaNa8YtUK1DFIK5rMgJ0PkVGsr
         6QzaCFEqb0b3Nu0Sr2ff1v7qhsLUWrz/tujY4kdyxCmVHqoQC8a3+jhOpAi1+MAP9N5Y
         HzpWV8Q9je66iEIUTIyv0w5scu89TF61ss52aofousC0IGAGUb7amI4qyk1lnHUSeTn4
         j1iqT6jEaVcTnnS/Aah9g0iu5uBxg3Inz8oEh1JdhD+p1UhHZR8SYT3zuxQnbOOAeWsp
         94P9/uLEIxn9o0FH3lfWfx51mQhVfEumuGmtI64oZhguLM+OOUBBkgVEsqqo8Gr8yLuF
         OWCw==
X-Forwarded-Encrypted: i=1; AL+hErHqx+TBehT8YHFdbpM6f7uJuEUnV073uHMjXRxsS4Sr2itlhZPH8gEl273eY+6eEYdT5fCny80efEIqnAWNdAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YcKF97WwZo40wFl9o94gn0yf90vZ8C4x/A1QwLTN298cqmV2D
	LnvVOD6LIscQxntaj43Y9PEX0PPxuzBkrHSQkTrn/uPtkPDKhOePdW0M
X-Gm-Gg: AZFdTZc64sSwbb/0BY1ManumDRRcLlzRr6iQXNqqgODQELzT3Wc7ERNNqyJGTIp0SoA
	F+oDBMoc4EXbOYVhHi5x09i8D5CRJAAfBx8JVD1pCnwoDM6maPoA+6c13gZLxzRWEeJpk+k1py4
	TVgtdU5NUbZUnDjlvO6kQUo3Y8jm8mTzBD338zXmMRGDvfk/fxRutgzNsKRd/0G31YNabU52fVB
	m0p6AM0fsNS8shocDYDIWdeEeV0rtwh/rHwM8amFOlXPZXwQdTktbbpFACeYOn2OOkLq85qvm8w
	hl71wdsR8P84rD7xff/31+dnXyVJ6HUpSg/pNyP+PZ/uiXDdKHllU5rM32wnaF2C8TvordnyRms
	ehukP0igAun2hAyySmY/2pj6FPVeRaikTJmka0J6BYMcKE28EaLaVnBsu+4Y6nKHfQP+NbIK7ww
	J33qjgfm9M6qTBzTFkUYnjS9RgfcImbgzadAc2M2YzV1kRDsiHlxRLvzs0D36g39zGqGZVi1q0m
	G1kVIcYcIXsCjeCk5/jYumUwC0meYik2MkPgMY794KiC5ROB3uEKEBnG7He7wEGiImLNL1apaPn
	C/7DruUZ6hSrXnWdcK1Ec2x8WGVRi+KOpAs/hLhVSReS1eDHu7pZ5hKzn2WCLkmeyGFLTTxe73C
	8rpB8FzRXydxqOPprUkxlczKihHTc0he9pRfZFEis5kZo1vZMr0L/B6WcMaAnph/UevnG+hOgua
	J7Xa4=
X-Received: by 2002:a05:6830:4429:b0:862:bb04:b554 with SMTP id 46e09a7af769-863158d000amr35129035a34.14.1796006387855;
        Sun, 29 Nov 2026 18:39:47 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86322db2d1asm21254554a34.4.2026.11.29.18.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:39:47 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/5] ublk: fix completion of short READ/WRITE
Date: Sun, 29 Nov 2026 20:39:25 -0600
Message-ID: <20261130023937.606428-1-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Jens,

Since commit a8a79eba22dc ("ublk: lift checks out of
ublk_{,un}map_io()"), a short result from the ublk server is ignored for
WRITE, and for READ on user copy, zero copy, auto buffer registration
and shmem zero copy devices: the request is completed in full.

Patch 1 fails READ/WRITE with an invalid result, so that partial
completion is safe.

Patch 2 fixes the kublk stripe target to commit the full length.

Patch 3 completes a short READ/WRITE by io->res again and requeues the
rest.

Patch 4 fails a short zone append.

Patch 5 adds a selftest covering short write and short read.

Thanks,
Ming

Ming Lei (5):
  ublk: fail READ/WRITE if the result from the server is invalid
  selftests: ublk: complete a striped request with its full length
  ublk: don't complete a short request in full
  ublk: fail a short zone append
  selftests: ublk: test that a short request isn't completed in full

 drivers/block/ublk_drv.c                     |  43 ++-
 tools/testing/selftests/ublk/Makefile        |   1 +
 tools/testing/selftests/ublk/stripe.c        |   5 +-
 tools/testing/selftests/ublk/test_loop_09.sh | 294 +++++++++++++++++++
 4 files changed, 334 insertions(+), 9 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_loop_09.sh


base-commit: 5f22fb20497f4983094131f00a734362300d22d2
-- 
2.56.1

