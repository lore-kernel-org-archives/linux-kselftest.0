Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246172;
	b=iIr5crLSjWzZ2KVwcKoSTjeEX9j5/rffzWlPWJbN0tmd8Kmt6tevJktsybSJAqA974ti
	 VNJEIL4+k8uFxFI418Ty/z5cLrPDHpOhIU3q7udrxKLWOZssMmAX9h6XPYYrMiolCOM/0
	 MaAIUnYX9JbPJO8OlWj4kD3w97LLcKDk49RDeOW4XjyGD1e8pZ7536DnvmQsbVZb4n86w
	 312IRbcJKXJXFKP7/sUjUWORqNrPyqaz1QAbcXB0aFJI+ya05eLhEWD4mDXl5KWJYwlOF
	 pVIIPgVLs+uApG+ps5nzmUZ3w+8Foq2gkSZ2fwJRaDuptmiSNN6sZKevtrP5oldHdPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kLdI9so8tyYEak6MF+5m4+WktZcd3NBCTdBeDFKPSGc=;
	b=uENC4PBVWzfXc6uqFtcfRyqhQaevl2KJzLzHbNCwkDxyQk9Y0rnrfkX9Lq7eedcd4L4I
	 UZWT4vFuR9YI7D9MIBBIyizrRDoNizLK4C2r8VsRfLFpfHhbCT7Y1DF8gq1KlKwfisR92
	 RH2wNI4CEZK43/PwKed4bB3KHg/wh4R6vUL8qzogqLknOU+oY+ZZgRkG10pdjANyS+bXH
	 EhBniIXCVj3GL4nQPqOA/eYJshCpuqlWrnW0EGVkAlQXqNHHCm60a+NC9ZaZzT6yJG7kJ
	 K0FXytCPzhnjo5ySGweDS6E2yq6+wsJkmMTywoqjaNEy1dHAS3ViSxjt2p+EYrArxQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azsuuOpa;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98C0606A327
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A98C0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azsuuOpa
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so170407c88.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 03:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797246171; x=1797850971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLdI9so8tyYEak6MF+5m4+WktZcd3NBCTdBeDFKPSGc=;
        b=azsuuOpa/YvanaoaApQb9DLirkJSSN5GW8PzSt2s9UEdrsJs36xHpwvqeZjd9/EKKC
         MISVkWjlZhT/2VwiBkpEMVbxknZQyh+UlYeYaDnEaDHaSohWHL3HztDj7Ojs5bE300rO
         PquVohjc3B8w6T43/+tEACVMw6xTAyPaEjjQ2xdWuuLmYqJTem6fE7kb/8kZovGDAXWe
         6+sihHQh1u1J8iK4KTnvGMNiUAQAL2YoeQ+TxBTfkDuZoT02eurTpvU2udRvOmjwcbG4
         6DRs0RircO3peeNvTM6x6xYva4vjM5lto7riVvPJyBiRgzkDmlr4Tpu+S8D3ynWCyiGI
         FYgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246171; x=1797850971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLdI9so8tyYEak6MF+5m4+WktZcd3NBCTdBeDFKPSGc=;
        b=gsxhoftGmFwd3Vf2xrNCfKAPXh09NkdZQ0hsS5e6RKwOWS4M0n7RM0EsI1iF0U3U/l
         dnh4Og7KcQDm6E4oT5pAGvnCabqWjACo2+LOexMXRvD6B8eHM+IYPNVXYP2teOY8z1My
         xEoeSqJodRQ4E2QBDB9xAhKAyj0vme9WsghsDgQDKrVYLxkYJUJYSeUmbYdEDE7/wHej
         mIu5aAUrH4JmHVt9WfWe8u5RWqg1Zp36LVJuSHdl0veiUpZgSb1JPpZIPOwwt8HdLTik
         vp1+IZfBLLj8IcOxvhVQsrQQ04YDVrXpn6mAPVrGCFN2EbERer5GAja7PyNPGzQm3E2x
         DH5Q==
X-Forwarded-Encrypted: i=1; AL+hErHtbChL2hCyNCmhY76dEDSPD7hu5sfO9UwUfyuV40KGeCKELIwMeHwqykl3sEbfFSEckZa2pha1rAU+/uPWHrY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9CdYvbmIiIwUdsf9SRBvTE5++rbNgM9dmS6r/VZR07GKsyghN
	dyp+f651p7mcm0UnU20QyflQeN9uHUV/VQSeqp/74T4B4eitaPujDnvH
X-Gm-Gg: AZFdTZeN3aQYPlfasCaCUu2yyq/rLP3lXA8lAAy7891KeQQpxsGuqs6kjujbGh5gkwy
	L+phPmiFSy0Gt0J2seRYbwDN5gWmYHNjbdCzWPN0OMqFdex7Ihxy6AEOQYRUs/mSDa4DKbKET8Q
	jqVK948FVzb1F0uC89nCissdHqm7AGb7/LjWf4EgmG6VrjycY5uiAwX7v2p1AAFJqGpOtA80fZx
	6F1ufC3LvI+0Lkg9MtKKJPMJqYTnPl7vDL5xDkSO4wfkxxTDsYufQkd8qxVI3erleeAtdGy0sAX
	9vO8APB4NkX4KBI7G81XgftnnNAd/l7TlrgxI49dDwXoOZnkQ97AEQU892IfuLqZyWeBS9cBjCt
	K8ixlFmHXaq1D4sKQuwXjh6UCuxmsJig3X3qrZUQMNlMC2kY9F/NdcJSQGlEO9rtyehboAR/2mA
	sd+wAZ8fKhXOWQ59A8KOqkP+JYMnriNCotRVsfYmqXtj+kCjRQ2dJlA+a9/xulpTfHG11OSmuBS
	2wCjc1d3/HNn8egXLi75auujM0usEsc09+SVB2ATfWAZ5ipJcsp13Uw931LsNyfQlQwTeFiyVXH
	FMx3vvxt8UN5gXCqzhCqHJiRTERg2C6hLED6FbK1K43BM3sj3p9oFcCTb939NyAgNQj3af8=
X-Received: by 2002:a05:7022:b15f:20b0:1b6:19f9:2320 with SMTP id a92af1059eb24-1b62518d2e5mr4609246c88.10.1797246170532;
        Mon, 14 Dec 2026 03:02:50 -0800 (PST)
Received: from mariano-dell.lan ([2803:9810:8266:bb08:e3fb:17cb:cda0:56fa])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm20951997c88.15.2026.12.14.03.02.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:02:49 -0800 (PST)
Sender: Mariano Baragiola <mariano.ignacio.baragiola@gmail.com>
From: Mariano Baragiola <mbaragiola@linux.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	hangbin.liu@linux.dev,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [PATCH net-next v3] selftests: net: hsr: reject duplicate ping replies
Date: Mon, 14 Dec 2026 08:02:45 -0300
Message-ID: <20261214110245.2064587-1-mbaragiola@linux.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <2ebac2a3-df09-44b5-bf35-6820e383384a@kernel.org>
References: <20261210101706.2637760-1-mbaragiola@linux.com> <2ebac2a3-df09-44b5-bf35-6820e383384a@kernel.org>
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

Hi Matt, Sebastian,

Thanks for pointing this out.

I checked the NIPA manifests and the net/hsr history for the three failing
branches (results 952908, 953088, and 953449). None included Sebastian's
PTP v15 series, so that series did not cause these failures.

All three debug failures reported one duplicate with no packet loss and
passed on retry. The corresponding non-debug runs passed too. V3 only
makes ping summaries with duplicates fail; it does not change forwarding.

The current wait can finish when the node tables are empty or unavailable,
and it proceeds after its timeout. That is a real test bug, but the logs do
not prove that it caused the duplicates. Result 953809 also printed
unresolved entries and later passed.

I will hold v4 while I reproduce this with an equivalent debug kernel and
capture the node tables immediately before the long pings and on failure.

Thanks,
Mariano
