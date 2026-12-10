Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919675;
	b=3AC1XtcoA/m7ySBTlqqsaHxSPKMUkNVEdLt2SGG8EMVXXkxeiZQLUtO2El9v1EcwL+Fn
	 vOl1USmX5gV2+thVxXAmGJcXUADPiNR/CPOZ4mNnAvaefe7j7cwFAtJzXEsMHyFas41Lp
	 5citRRzmQRpY+oglMYDhzAzCXZZqEoyPvC0I5BduTOiU/7mO9sOQrm2INymN9kPoE5Qwd
	 iEHiMcWXgnFFC5iT+RvF4Avi5vOUyGNFF/orstjn6eDPsXh/OUAgZivXbfucGh8ZQxeVq
	 vgrq12dkQXpOpSjTiN+8TUIWUju3yB8kvIfxQ/QD9MEtjb4nvzvXIsnNNokRK05kEtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4Z56jSKs4ML2YTBhjf8Yw57r27R9gPjGQ+rrl4ymosQ=;
	b=Np6zxhT92wdMnKxhE7LdrPbCfRLKjW28PJ88Db5VvkwGz2UYlpZkCv2t4F3J562zOVSk
	 LBaWyoYbOEI3OSGmybzuTZ13gNhXzrFfdff/F8kg/0MNW1G9A30uE8Rah1BfrA8ybEkq4
	 jhgP8hW7vqB2zHJbg6C1FwClLKvLYLI7Zuh3Ezt5X0fhsb2oPMt4g1gNC6VsWPuy1TeV5
	 r6mMI+X6ZhzvJF5XT5dWrgbnkAYWo7Vj/aOn15vpI5BJzllWxsP+UfGyvHQO1ID4iRCVX
	 WbyawxPk10OtatJlimJjnnHT/Y6YBRlFdwSFK04/5K0O/QMe1rp49WwBKnwnPzWt7Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=LJfYnhrS;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FB5606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 16:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29FB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=LJfYnhrS
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862b090e3c3so27962a34.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 08:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796919673; x=1797524473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Z56jSKs4ML2YTBhjf8Yw57r27R9gPjGQ+rrl4ymosQ=;
        b=LJfYnhrSHn4CKqT5CyujUOzv44WZvl7u1ec3rv5tlGF4llYrH79gItJYTbnpDOD1n4
         q3cJX/WM8sd/LMktkgMaMecEcfK2E61AHOz4rAVxo/qALdpE9Ehq8J9JgGcDGVVcFpys
         cV/IGj8FXATwJMygbLUgWUROF2CWvvTjxrjzg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919673; x=1797524473;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Z56jSKs4ML2YTBhjf8Yw57r27R9gPjGQ+rrl4ymosQ=;
        b=MsPWg1bqQgcPevdOgU9kvQZOmtF5TYxUqxyPRJkFcrCWvyCJL5TydMmS0B+ZBBlQgP
         FhKTtjoy2fYWiRXU+IrLqqxE5xSPrismZh7UVaeO4EUIBDTwDONXIgtVaKdpVBST+hkm
         gARKwQmDgG2xluY2MKLfEdwN0tzkOGNTibMQRbEgjNm717x35rBsVzqMjHmbBfvhhx2c
         q0qvOYBpRj0dhLz4j9DORcFU4Tlwrtei+fObtoSC7haFZpGj2U8cxcrXbvG/NVbMNVpi
         jZ4WgjnitApBkWQdNrxaqIzTV11R8mzVUkvqWLPzSEFYC01XrnrQH+PseNK5cdBeo/PZ
         AxKA==
X-Gm-Message-State: APuU4Z9ZqImBWn7VqZBKlATzW42MkRjN1q7NkOOGKZkumuckJAQk7OLU
	jn6FrF6or2vOJahyUDn5/6T/lXUZhnNGOaK772tF6rTo8nv8+h1g2Loy9JXtIIjU95Zb9YhXjbE
	ALW+lvN4=
X-Gm-Gg: AZFdTZcTai6X5bf6A8+HTwOrrnKZltSClBg8h1s6y5PeA66zciIfM2CF2ibusw3Agd/
	tzR0hCcbnpR3M2TFuZp/wKT9c/fMSqzHwOP6amnIUXcpwuL2/mMXLbyCAxe2guHxzRSh6S45JmJ
	nzyO0eleoFQAalYlqPqO/eoAGlk+8MF0snCGyfGe2uovrKAMqtaHayEaJG+nDPDVp2Ry5b9e1mX
	4/cB/yBWxlLhNqBZmRLj6TI1hfDAof9SrXE4iWBIaJ80ulfL7yUMym8/hwHQkWO8rfnRPML9mCG
	AUJylt8Nvr2nL4oKgai8f9TrX6dvZ+dOqmRbcqSuJQqVtj/BwCsyWw7P/uhFHlkRE/UJezogM0n
	ursIrmmiufEQdfWjqIGL3Y15JI/gjNlhBt+KcB1neDhGjs+Lvs66I44+TNgxbrWNm2HxwgZvGVz
	3GkF1/Bg1woIvEeMLf8s2vXlOeNe8rZq/wLHE4w6GxJxesquE0iDwf3sXt8ZgOR0aFbxL3wwn/H
	K3E13a4+tPRUaguMAec2XrwxfsJyudJWteBq1vfbt67Ni75uPUjfKIjGM/Q1g8WvfBA0i5K6oZW
	FROuDxfiwD+xIgLeKloK8RNDxspprQIt+djMWnejuF6anWaOtqNzQbo0IYk=
X-Received: by 2002:a05:6830:25d3:b0:806:d79a:c932 with SMTP id 46e09a7af769-8643c55b92amr5070530a34.20.1796919672978;
        Thu, 10 Dec 2026 08:21:12 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55d5b2sm6076477a34.1.2026.12.10.08.21.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:21:12 -0800 (PST)
Message-ID: <5ef1360b-3790-4c99-b516-b95eeec7f72c@linuxfoundation.org>
Date: Thu, 10 Dec 2026 09:21:10 -0700
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: selftests: resctrl patch ready for inclusion
To: Reinette Chatre <reinette.chatre@intel.com>, Shuah Khan <shuah@kernel.org>
Cc: "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>
References: <3f13e654-d09f-4c96-ab6e-d602421db758@intel.com>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <3f13e654-d09f-4c96-ab6e-d602421db758@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 08:44, Reinette Chatre wrote:
> Hi Shuah,
> 
> If you are still accepting patches for the upcoming merge window, could you please
> consider including one from resctrl:
> 	
> 	selftests/resctrl: Recognise aarch64 as a vendor for L3_NONCONT_CAT
> 	https://lore.kernel.org/lkml/20261115081245.8622-1-icheng@nvidia.com/
> 
Thanks. Applied to ksefltest next branch for  Linux 7.5-rc1

thanks,
-- Shuah
