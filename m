Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795438;
	b=ZERxyaFl+HfHzQFWpqknN4l69d+ZLvgNayF0jqNZtyeILtIONEJzEwrCIrj2bLthMTib
	 RoZ5sxnX8X0lrNBMF9pccQ0yVE/eo1CPl2IJqFqpzFaz91L7CQ3Ao64vPvhev3x9iCgPJ
	 G3MU66GKVkOFe955y+7UXP2B2It831A5tZOBUKts8ERekaZCc2XL865wYhJIR9R9+GYkm
	 O/+G+5UDd2yAlpkkb8kSjwOuOUaSrhAtVKdIh7Me9cfWIvgKmCZ4mjpvtfrevilG3PUI4
	 zoHw3bLMrKpmYv8fI8FTTVYyVp7hrL0iujX/j9HcWFsS0boCKo/XiEypKXgHQ7LXmng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=prn4s8p16iAGBev9Ue49eaNXoKppQMfQDw4FJPV3f8A=;
	b=o8wSYbhwOcjVkpzKNcrMhvtMniw9a0rOpqDb2GvURMEhifCG5Fz1hbNxFdVrhM7421YG
	 E8x3Sv7FBGJX6u046xWcV9zx3q7eMx8vByjmPNiGvAnkBVztvL3XYSzSCFLY4MKl8wkJC
	 T83W+6fWlz7ReTBIGpUlLB/ithl1ce7mt10D/jy3UUuS2k+USK520gvu7f+JKt+oU6GBa
	 0bCFbDzQLjjDKmFpNM3LUPuUa1O/pEHCpz+fMQhKmtgIMMwDGk2oR7VZyg/Ab3btVn+rv
	 e0thHJQ72Zts6uj4M1uI+eJE3ABHggLTx8ZotFk1bvmegsahwd//WfZiCmNdrpnxQ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzmH6oFg;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4808606A32F
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 19:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4808606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzmH6oFg
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681d79e0330so444232d50.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 11:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795437; x=1798400237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=prn4s8p16iAGBev9Ue49eaNXoKppQMfQDw4FJPV3f8A=;
        b=fzmH6oFgDZ44JPP4DXanTzvGgynGqFYKdAugV9jxm8xtbH4VYIkgg8+8HH8QdWwACe
         RLovTZxIwhY70r3xlwFQKR5FU44IS/TxncGljYVkw2AVrK2KgWkomLc3wRZ7FV/kh67E
         1xsjNPGHjflSwBp7OkV0gG0fAeDRJ/kIKl2NDO4tRFdQmxpQj/wZwoh/Oaiey+zOPPQC
         gNPPVNqJI+KS8bg3gJDizunBV8USMA7mm1BJqR/uULtHuEG4WFRDoXff6KYq47yDfCQn
         W/IHs8dkwtIN1s4wdkEvjfxjbhyPY4PgLzAcTFitcKzTANYFwBPAyUfK3ypjPnSopWvE
         yMXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795437; x=1798400237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=prn4s8p16iAGBev9Ue49eaNXoKppQMfQDw4FJPV3f8A=;
        b=wBl4FZ3xaW3YIKC+Cvcng+ySrH2PxZECyP+UFQPElU5D0z6imOAf2+lR8uCfcSd199
         lYH23l2GXbjeQQndeJUQyh88Pnl8xkGKojvMGxu+rBkEaAEqJtvrGs0lCckqTpDooiKX
         1NIgAsYzoGrn2+F7LnpgSKK71+3yEa4U0U2GA33UiYTO59/ji/OJTZRM5TWe6s+XD2rw
         +NlDJr5Ft+wW3I2lgwnAz5ne7VDcrbwa9VOZm3IlHrrvWsBPhE+s69ME00w+qAjkTrwQ
         YddxTn089/SStzz0esQmERseZTXf6n1GpEeoHt/wszl6ifjIzRyXIjaeixOu0kI5X0Ak
         z3xQ==
X-Forwarded-Encrypted: i=1; AL+hErHjth/QWhT36MHqrS8iqnlcGGTRE/tKlU3ut+5njqbl8GOhHWdc0WIPkbz2xaEjYdI0Qq4xFXLnRAOB6EpUmw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCmPro75vOy/WJAr+hDEsCtLd91UdGmurcfdVKUoPrVLitajdX
	amUopqPQ0lF1vp6Yic1e5OPDUV/SdU7dw068D1yIUUEYiVRCYWX/hbjaA69xe+eSn8z9
X-Gm-Gg: AZFdTZcZs4skANoVKDPmhI8o9bdH3nDWsYvsiCA/9BToM2tNED4uok6rpwIKD4bBDWm
	pnJgeRB9577HKyTicmK/QQKdtaUKyxJJqTuPos3W3Rqz9CcQ2Kad/VONGQOgnyd9lEXmQm9BegI
	7E/V2OOUU6DhbTM5gSnPj/HZcoYCJXA8TkqmX58WSSl4f8Dblf3XzkKkvCUeW/Ut/2IUCVZUqKu
	jrJhvX5rLwTIjukeOG28PhUPmZCwmO1Gdmaqk+Kx5QOsVE4h+lYvKRE224DdVMkl0dAiNJPqHvC
	J7UYKOD7imGoPD+IdYRv9eFH8wvBmgP8wexbHV+ydCh/pFR21l4f9sGoxedwV3YEwQ7TQ75FnxB
	yEhllFExVNPCyZ3Z+emauoA7fSOQxkkGSOA7spM4UC42fHqZ3diAmJl/A+6ydM/0kjU6wCCyduj
	luJYhR6tkuh0cfGrsHMzW3O4LhMk8JQXDDnDGpCQSog8lIsu/+VceuQegUfwO/hTaYlODSpnnJv
	fckCWkK8KkuORO2UuakZHnVtJHgiN82s+DM02gimdR5XlDcP6AB9RQdIYfzfEHKpilvhuKbJexf
	stnP9V0uDIf0UTzCPD2nTiASxmenJhIHl6/Z0oudqtXqcgz1/BUKCB/FcuUVidx/krg1xXmT3bH
	3aITMa1KNlxBDZ/J6qa5JoCgoHrX0JHP7UBxMRgqN
X-Received: by 2002:a05:690e:1090:10b0:680:490a:482 with SMTP id 956f58d0204a3-681d996a607mr907438d50.7.1797795436916;
        Sun, 20 Dec 2026 11:37:16 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm1226029d50.14.2026.12.20.11.37.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:16 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Date: Sun, 20 Dec 2026 11:37:11 -0800
Message-ID: <20261220193713.65239-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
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

This series factors the report queue helpers behind an
explicit queue argument. KUnit tests can then exercise a
private queue without disturbing live producers.

A v2 was prepared but not posted, so the changes below
are listed from v1:
- Drop the nr_dropped ABI. User-space producers receive
  -EBUSY and can count failed submissions themselves.
- Drop empty and inverted range rejection. Input
  validation remains the producer's responsibility.
- Rename the helpers to damon_submit_report_to() and
  damon_report_exist_in(), as suggested in review.
- Trim the KUnit tests to queue behavior, including the
  held-lock -EBUSY case, and use plain tabs.

This series is based on damon/next. It should be applied
before the hardware-sampled producer RFC, which extends
these explicit-queue helpers with producer matching and
replaces damon_report_exist() with
damon_report_exist_for_producer().

Ravi Jonnalagadda (2):
  mm/damon: factor report queue helpers behind an explicit queue
    argument
  mm/damon: add KUnit tests for report queue behavior

 mm/damon/core.c             | 48 ++++++++++++++++++++++---------------
 mm/damon/tests/core-kunit.h | 44 ++++++++++++++++++++++++++++++++++
 2 files changed, 73 insertions(+), 19 deletions(-)

