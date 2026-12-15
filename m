Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322653;
	b=eHA4h/EzMgmtBuxwkALiKA44ibjTOcX/Ien8ea/oVhKysKut0CS4kaD9o2KBcOL208Zz
	 rX1X4EcWXUmRE8RR04YlkQ5Y0vg+Ma59+AGG6lGUcMsaF+ElYjex7F337i5aTJtMGptPs
	 ReV2igrIlal+/mVKr8BalN/0gjZUYcc+9qXGDJYgkVkUEJIAifqUh6Nq2VCmNsm8Woyks
	 X0UfyV3vG+tAKuLrO2safJD3T2kTn8TbO0SybgGNli4ZRcyG64qG5UMonizH8m3g71b5U
	 CoJz7RX1yLQsxEcnTnAZN6kQ8J41i6eSRI1b0tD7w6gvojUksgjEAMCovT/AVIwN4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=zyJELT1guCVXKfiIX3DGav3WR8myxgZCwtnOQodfl1U=;
	b=VYuCMa5EiKtYyQvmUOhjwmaSj9CZ9ONwTG9lEZibpvogVTs8fsF4yDuLzJBWe0Xs32dI
	 9ptfOqMZKfwSdl2VKnDaKg2L8M3N+k3zrnwWDW8+V6PKjsLUxoOvMWPcTTC4lF+HnWSQJ
	 P1KfqoZsBk+y0/iMTcn7KF6Kg4g8Q9EOuO5WIGW+OaTr1LYAIPzfnZnZHxQwC1sT9Wln/
	 k2SjjmtMhCr6JR87GAIG59xQNiAZpvpZ4BRzy2SR/CeQhw1KropJVY4ToLyI3lw5knoDV
	 olh7pKCu5XM4rO9qzHHcOEawpSKDsGl0dcllMjYcPENJHutS+nSevQtv5sL2Zx+xmIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v2qP/zs0";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACEC606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 08:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ACEC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2qP/zs0
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf160dso442682c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 00:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322652; x=1797927452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyJELT1guCVXKfiIX3DGav3WR8myxgZCwtnOQodfl1U=;
        b=v2qP/zs0jcvnAAdPK3jhsuUSvp/fBh7t6mMrF3sdkVd9OgkSBdva6/mxGn0jsljk37
         Srx4x+ggnHFKbVYwORKdmbqz4Zj9Nn9xUDOYmSyDqsiJdjZpsrQxyhDMJNkiYZFRnvYJ
         wDU0Inyp0271i5pgZtNr39HjqhvLI7jYgXFm7tsIFJKj9gXPYt+z6iCE1HevjPw4BfRg
         Icz5el6uSx6+u8KCGEpHyP6Rk/yRKjRINKqhhLjCGJG+xsYnr8QItfYWHMommlA4ZshV
         NbcPcS/AiysYnWnOjHw+V/UWukzh7D78g2gccioSxLOBwvGoo0f9HzXr/EU3ekAB8Har
         MyAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322652; x=1797927452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zyJELT1guCVXKfiIX3DGav3WR8myxgZCwtnOQodfl1U=;
        b=B0U9iQPkuMr3h3R6rzFE5y7VcmlatlOUR7MW/C5QR5lW8QpGWwkrf3MhFBOBJ9F3v7
         2m3CL02Fc9i7aZS0GUn8wvyF+4BRxaiEpEvRBQ7xi7k6xJjfwc4k4Ew74xXfBTo5ifYv
         /zHS0tBPTl8NMNMsHI/mjR59mcrpkT5quNaDe+TzgXl+EznFiD1u9S251+/pXUaMkqAU
         yixBeDILdPGLFqbz06l1MJym8surAhP4Qrxfezi29wcExubk8xqcEkTqDLD8bwKDVvHD
         utCxMAI/wCRzVypzeW/Zm44zKh9z2IeCKxJaxybr2IuUmHXWrEbnaKqivogGxNE9m6nP
         HuVw==
X-Forwarded-Encrypted: i=1; AL+hErGzY7jlk0jXybyQYXGuMFmdfkSiHL6HQAnkosTJHG1z3RAXjv3a9FIcLz/ds2E+aJ3yYQr8+xnsiOqyYxrF3jc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RNJXxPSp6w9D7Eyo5JIOTSfNgWvRTS/zI0eErerJMDXtKXl+8
	+I62p2JlH+qAb9LVu/AfUWTka1T05YLw/WuhXV0PGudFzoP5QO3rT+2o
X-Gm-Gg: AZFdTZeX93cY/VS13KkNKuOSsdGwRqEkhgoZs+x0oFSVhArOMSC4FWpO3tRKGb2t8cB
	znWM8iBtsUl2gyHJXOd1dt6roZhPlun6U9trg71AzHdrCJI2ACiW7yUTvDeZrJwXeFxZipXh1wn
	hERCwcabCQPMg+I92qZS+lW2Zh5D5O5E+XUqqtn6WD+E65F7UPsA1J9O7+ChAKfv1AAySN8FHA2
	8UyzzWuNp4kymyrcFgbj5Mr1DyqaO2zNeSflSNDGmMRTQDXpTW0J868k4tWaQ1ifIHiwPncE3m8
	AsITHYLQaRnymPmJAxcEo8WXKU9aczsjpMdk7m0F8BsTrY2Z1XaLZeGOOGNAMtxeZK6yXC2gbn7
	bsZG7kDFbG3byA0o8gLHWKS1q4HnnCxTJjTJ8lsJeCvg8CyPu3uN5KIIrk89/YOEO0JnAOFNI45
	RyGa9ze8kK4lIPBLYkNq7W+WjPb33F4RzTJTS3y+KEB0FtiWZxH8S9jAd2fbPnZ8WTUsdmAjgy+
	U0rxxdRjswggQkwj+H8U2jJ4q/e5ZWy8JVR/Yj4DXTyGsnJu8qc4DWpMs4wGy5fwYGCHq0lCQSJ
	S9/Ynvg2qyf+kv7aC+49vbzSsxbXalW5xUsJfLtDpFVCpclcdiEhG/EjJ8LHb06z6PJTpUg/pUl
	sEhlpIVx/yscmnSD4Q/YtIKWRMhn4p7M=
X-Received: by 2002:a05:701a:6982:10b0:1b7:7bba:4245 with SMTP id a92af1059eb24-1b77bba43a5mr2757909c88.4.1797322651903;
        Tue, 15 Dec 2026 00:17:31 -0800 (PST)
Received: from mariano-dell.taild6b28d.ts.net ([190.246.206.79])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm2736449c88.1.2026.12.15.00.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:17:31 -0800 (PST)
Sender: Mariano Baragiola <mariano.ignacio.baragiola@gmail.com>
From: Mariano Baragiola <mbaragiola@linux.com>
To: matttbe@kernel.org
Cc: Felix Maurer <fmaurer@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: Re: [PATCH net-next v4] selftests: net: hsr: reject duplicate ping replies
Date: Tue, 15 Dec 2026 05:17:25 -0300
Message-ID: <20261215081725.3078123-1-mbaragiola@linux.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <27258368-bb36-4a1a-8585-7d1372daafb1@kernel.org>
References: <20261214141336.2299286-1-mbaragiola@linux.com> <27258368-bb36-4a1a-8585-7d1372daafb1@kernel.org>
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

Hi Matt,

> Correct, but then why did you send the exact same code from v3? We don't
> want selftests introducing flakyness.

You're right. I wanted to document the local reproduction, but I
should have investigated the cause before resending. Sorry for the
noise.

I traced the duplicate delivery on a debug kernel using kprobes on
hsr_register_frame_out(), hsr_get_seq_block() and
hsr_check_duplicate().

In one case, two copies of HSR sequence number 64589 arrived on
different slave interfaces 347 us apart. Both reached the master
port. The first arrived when the bitmap block was 400 ticks old,
the second when it was 401 ticks old (HZ=1000).

hsr_get_seq_block() expired the block between the two copies and
returned an empty bitmap for the second one. I observed the same
behaviour with another pair 876 us apart.

This appears to be a consequence of ageing the block from its
creation rather than ageing individual sequence numbers.

Felix described the same effect for PRP in commit 8908c3c8cef
("selftests: hsr: Add tests for more link faults with PRP"), where
the test explicitly tolerates occasional duplicates.

The comment above hsr_check_duplicate() also notes that the
requirement to prefer accepting an occasional duplicate over
rejecting a legitimate frame is explicit for PRP, and applies the
same reasoning to HSR.

I tried refreshing the block timestamp locally. That eliminated the
failures in 30 consecutive runs, but it can also keep stale sequence
numbers alive and cause legitimate frames to be dropped after a
sender restarts. I don't think that is a safe fix.

Is occasional duplicate delivery at the block expiry boundary also
considered acceptable for HSR? If so, would a separate deterministic
test for duplicate suppression be preferable to enforcing zero
duplicates in the existing long ping test?

I don't see a reason to exempt debug kernels specifically, as the
expiry mechanism is not specific to debug builds.

I'll hold off on another revision until we agree on the expected
behaviour.

Thanks,
Mariano
