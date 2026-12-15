Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.86.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343567;
	b=4CaQSgGlbSkHSbuXQcWt1Ti8Rtk5DAf+dZgZhUQOO66YD5scoNwX2FrLzNZBpxv6UM1Q
	 5oYiqFVLUz7mrtggsVE+g5++kv4Gw9QjnozW3ZR/ctTd0MDjzeeLG2bZaUnJh5kQR5b8n
	 wJTEVsU3trrje3uftjiJYJ9qOMjr+733d3LObL60Zls2LZrRQKR0fiY0WARmQJ6Pu0y2B
	 UjSxt6fcF+VyjeLouDTVq3EeesKLLPza/6Zx4KSSzXBPqE8C51hY051inqbRfUNuvfYjo
	 geKwG2NX7Zqx+vQNLIKC00TY9TGKtaJnAXD5GbkK9oj2KEIerkci79TdZml8mnHOgHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343567;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Date:From:To:Message-ID:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=hIUqeQyJ0HBHVbpmQDqDDQBcXPjd5/Rsb0DSymyN6wI=;
	b=N27FOISVeldb7CNaSvVzfL7kVPyuAzP/4t59gfWxfwi1M7G21fPX0Hh/KfajLWT0yRGQ
	 V1PMAS6kjMV7LRTF/0KCF3i9BIRXHTHHBzi8o3aLpvOu94n+0X/Qg570FaednIHQrJwoR
	 8fhBTnjiSjBR4OK4N+PV1PWqqI/2IB6BfEqdqldx/y3n1+egc0PMJkUW3MDRNlxWCmdKu
	 i1hPwrJR9+P5Fy0UWdPYPhE53FvC7fysk0OsBeHzzbEOj9VtVoohUpaAFn9sCnRrUTN//
	 ap2V/7oSuEWx7EnzRWnj3Xa0wpTHW/PDo5n+brsJVmJrWffrB4IRXQIp2xaehmIRYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rocketmail.com;
	spf=pass smtp.mailfrom=rocketmail.com;
	dkim=pass header.d=rocketmail.com header.i=@rocketmail.com header.a=rsa-sha256 header.s=s2048 header.b=oZmQh1Vq;
	arc=none smtp.remote-ip=34.2.86.21
Received: from sonic.asd.mail.yahoo.com (sonic-euwe4-0022.asd.mail.yahoo.com [34.2.86.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB286606A322
	for <multikernel@lists.linux.dev>; Tue, 15 Dec 2026 14:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB286606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rocketmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rocketmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rocketmail.com header.i=@rocketmail.com header.a=rsa-sha256 header.s=s2048 header.b=oZmQh1Vq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rocketmail.com;
 s=s2048; t=1797343565; bh=hIUqeQyJ0HBHVbpmQDqDDQBcXPjd5/Rsb0DSymyN6wI=;
 h=Date:From:To:References:Subject:Content-Type:From:Subject:Reply-To:Content-Type;
 b=oZmQh1VqC0o+8dfglcFrUblqxmcsiIyfdXTkGXVpESAfxnB+bclD9yZFHpzp8L6tAyfsv8Y6PQ2
 uS95eBs0mElXXrMcc8zEG3VrwhQNujDRM+cRaZXejXlzXloeNuwfBrS5+D805esyELlp9ug+66Biq
 9N3yozgJYgDsQ1HdNlxj7jaPgsCcNe67GJpCrzlmkHIU/sMsjw6fBldpqGS9EkzdxC0jiUYl3Jt1Y
 42W1MYyr9DBSG4pQ75+q4R/6iknu36tjhaXLPaWSO1OJpNz1tH2V8rxg1sUQSBfvFy4ieiLjjHGel
 8LjQ/034lUMLL6A4zI22D+JNjXfsDi4zh4uw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797343565; bh=cRzWPMu4TWQ98MvrSE4w91aPfcI7PeMkGZWxH6bNJRA=;
 h=X-Sonic-MF:Date:From:To:Subject:From:Subject; b=rn3dIK2ZHNIIW3J5f/Op/IIyGrW
 79RbbQCSa9qBshRR6l4TfqyQ3OnwHUJ7VsDScZGp+gMYVIByJyUSaPFxY7wR+BeqtgCnYZE6jT1vW
 Zf0Q0O2rqYnjQzTGaEnPrXPSxpM5urldXsLmeE9zZjAsSz+ND33dw5/P2MUex4trSC/Z0SjiHFoTM
 J6CqSe4YEtrHbkHqIiV328Z4q0jXgdAy59VaHxLQpDVQFzmn5G6QXYZyorzYteDynzihGtOPKY9Hz
 goEM66yn0zw7vvtmvKahx/LmpKVXL3haIn5RpoVdt38dmt8DZQ/R/QXC4QokXADbJXOfDSdWLyOH9
 PJN+o9Q==
X-YMail-OSG: FgOxeZQVM1mEo5Zz_KeJ7xoHFGA.wPXBflpGmyJBja0oOlmFYwFBCQln5zT5UEd
 9cz4_7J5EAQjA8ci6gaSdlNqCG0us1af9LkiY3OMZmawdCOAaejOmRyejP263DcwJkGGY9HQ_c2x
 DrQSjY_9XXx8ZZysZw4ZsfTcgD_9_fqnmuKko_.3uUdCe_kPHmJqQ4lLZIm546eCF1HX7WkSVYJf
 nUkeBUDGR.UPfZnXBcOn6mZcgDFG.YcxMybrG53iKQ5G8eZ6bQTahJpOYwgkjGV3oFVmGvUVOozw
 5VzZweCTPejqD6nWfOuu0MP0oEHl2OMm.hy4EuAX0i4_2cgWNMAEQnbZNHzRqK_6fxCBqFZ1PZ1z
 _l1A35S3aaj75g3124DBz0hQ3CMAee6ZSFTIJWmflHWrAsVjOhirzsYlD1Hmp0jHxrd2EtIHkXbQ
 hRpBdCkuSW12gau62RFJmvzAQbGo3U80uGPzwgydD9kw12fpLf.8MQECk64l19t2cNdCygyeFUuy
 8wWkVxQ429gc4Bddrm45llA_CqQgaShU_nCDocCzUCsLLcjtyJz5J0c8Vbq7QezvkyS.FLABaAro
 D.WQsGSgiXDkS7G.HlEoiWuseRrlL1.veCCTg9sMsNChsEA1GE_q4G9aOgtpJzC.GYeYG9kcaNn0
 gfPbb3HMNcfzaOJEVSSdpzOOborXhF7bRttXPLV.r7qXV7nota8j6IOhZflbhsFDawMCzs8dNa0X
 Qsfl7d0aYbfnvNV2wmUG0Ys8ECYPDpGowNSyDYKaNRpeQCLMCYEukoIAF._5AXJncVHni8SkWNAV
 tZIBmHnCu7rv5M3uoXPWLROyo2mPKq52OeOQGlKPjHVhutI_sJ1r3u.tUMmAy.6f6ookKE0VEiHn
 aNxBg2ksas84UhBrAinWmRTN.rNoxwfUTirnuxIMB90HJMRBxvi0gt5NqGm98SNGE_XYyXPgz_g5
 UHlz7nNwrhGnlhceRcxbL0zJOk_fhq3VQ3gKQKk.NqYp2bUKcnSbTvtfnoTRFfTMzKzBO6YfMrh9
 1MAtifpTJt1sw21K8TPrgE4q.iBhAlRXD0a8N4z4UCsjKZIFW8peQRrUpGor0NEo9avxuhBFgrPZ
 g9L94u6j5vbpBpkFeHTwAh3Fd8jBNubfWhL5Ms_IuRlc1BJqYIoWBMwmxNDhzG4LzIbT1mxL.G1K
 shohhWVyrlm2LQWW9jBuXkrXETDpKGJqc3Q_LR6tuBKqnSJAN..Imd.fmjM7s4REnzWj0OKLZ4N8
 C90GWwEYB5jI0sB1w8DSh7gFml9kMTj6pSXm2QgIZnDuLgp.pBzwjMbOX9qBECJcJ_3sG_D5ZbAP
 wuLFLpeXgy_S29gu0lEXAvIZChwh1t176ZeU0jXxvFmw0aU4Mr1ll7e_j.p4R1YgxiM1qrCW6JiD
 cbbfTJqOtY5D6.WG40An3SliGX95GHeatnitg8whhFKovIqdSuM6uhVd.52U.AsPr.PESyaZD4vt
 eLWcaMBBhHoWmtpRb9sAF0JEOk24eutNgYmMhlZaNlTMcGmdGYaXZNJmWnRup4.p_gqwT0LcxUsE
 qHEhw_YlRfmeaA1FQg6ise6og9pCK0ynqQvJKYc7ACsp3TKTeAgclSpQuT6k.2guLULxGYjwCcov
 4CeZEoSFuKeCmVblXxsO82Sjck07dm2c1Lmwlu5taeEfz37ArgPIro1UsCjHBO_CpHFVj3cssRLg
 3Sch621t0PcDT63nDZVmL4F9X_Ys8MEcAdRRbAoh1n_Jw0UC0_XIO1VSCcBW6xMr9zZRkfD7BXXk
 9SUI97L723X6EatgmTYIyzekuTX3.uFu562VT83TzhL9pjAIcWW7bOrKNY65p6X2FvUNEuyiIk5v
 nb7b17YASdfvFi2ES25bQzDt4L_a_XdSJZE_8jkc6hZWM2Ffjh1FHLq.mRs1wXRwwmNu3GyD10r3
 1DBbWx9Wto1Q1FnKJ5PI9M7POH7Ajsjs7eAJLNn6lOzGYgoUQwwJJ6paojEFWZVafAbqbcnZSuir
 981FhEI4kTJ2357YXMhUefCh5p0U59TOc40FPdxp.xUt_LNTFcvG4IbsgEsnYfpgJd65Fz_BHUSh
 7SjG0O6u8rPzwyt.noGxJvcszXjtujKvq7m_QDmKpxhkQqEP6JJA-
X-Sonic-MF: <jan.dvorak@rocketmail.com>
X-Sonic-ID: fbca28b3-4564-44b1-91ed-77172211a418
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe4-prod-sonicconsumer-svc-101 with HTTP; Tue, 15 Dec 2026 14:06:05 +0000
Date: Tue, 15 Dec 2026 14:03:27 +0000 (UTC)
From: Jan Dvorak <jan.dvorak@rocketmail.com>
To: "multikernel@lists.linux.dev" <multikernel@lists.linux.dev>
Message-ID: <121495644.317958.1797343407331@mail.yahoo.com>
References: <121495644.317958.1797343407331.ref@mail.yahoo.com>
Subject: SR-IOV VF assignment on Mellanox ConnectX-4 Lx
X-Mailing-List: multikernel@lists.linux.dev
List-Id: <multikernel.lists.linux.dev>
List-Post: <mailto:multikernel@lists.linux.dev>
List-Help: <mailto:multikernel+help@lists.linux.dev>
List-Subscribe: <mailto:multikernel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:multikernel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:multikernel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 YMailCLDNovation


Hi,
I am currently experimenting with Multikernel on bare-metal hardware and have encountered an issue with assigning SR-IOV virtual functions to secondary kernel instances.
My test environment:

- HPE ProLiant DL380 Gen10
- Dual Intel Xeon Gold 6248
- Mellanox ConnectX-4 Lx (MT27710)
- Rocky Linux 10
- Multikernel 7.0.14-mk6

Assigning an entire physical function (PF) to a secondary kernel works correctly, including network connectivity. However, when assigning an individual virtual function (VF), the device is not enumerated by the secondary kernel.

So far, I have observed the following:

- The VF is successfully bound to mk_pciback on the primary kernel.
- The VF is described in the generated device tree, including its vendor and device IDs.
- The secondary kernel initializes the PCI host bridge through mk_pcifront, but no PCI device is enumerated.
- Reading the vendor/device ID register (offset 0x00) of the VF on the primary kernel returns 0xffffffff.

I suspect this may be related to the standard SR-IOV enumeration mechanism, where the Linux PCI subsystem obtains VF identification and resource information from the parent PF. Is assigning individual SR-IOV VFs to secondary kernel instances currently supported, or is this a known limitation of the current implementation?

I would be happy to provide additional diagnostic information or test potential patches on my hardware.

Thanks for your time and for your work on Multikernel.

Best regards,
Jan Dvorak
